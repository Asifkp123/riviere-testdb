import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Models/newProductModel.dart';
import '../../../Models/productModel.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../modalClass/activityModel.dart';
import '../modalClass/modals.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
import 'package:universal_html/html.dart' as html;

import 'CustomerCareWebMainProvider.dart';
// import 'dart:html' as html;

class ActivityLogsProvider with ChangeNotifier {
  ActivityLogsProvider() {
    _generateDateRangesForCurrentMonth();
    getRegionsForAdmin();
    fetchActivityRegions();
    // getAllProducts("");
  }

  // Text controller for remark dialog
  TextEditingController remarkController = TextEditingController();

  // Build status chip widget
  Widget buildStatusChip(String status, {bool showDropdown = true}) {
    Color backgroundColor;
    Color textColor;
    Color borderColor;
    IconData? icon;
    Image? image;

    switch (status.toLowerCase()) {
      case 'pending':
        backgroundColor = const Color(0xFFFFA726).withOpacity(0.15);
        textColor = const Color(0xFFFFA726);
        borderColor = const Color(0xFFFFA726);
        icon = null;
        image = const Image(
          image: AssetImage(
            "assets/web/pending_icon.png",
          ),
          height: 14,
          width: 14,
        );
        break;
      case 'attending':
        backgroundColor = const Color(0xFF7986CB).withOpacity(0.15);
        textColor = const Color(0xFF7986CB);
        borderColor = const Color(0xFF7986CB);
        icon = Icons.person;
        break;
      case 'accepted':
        backgroundColor = const Color(0xFF4CAF50).withOpacity(0.15);
        textColor = const Color(0xFF4CAF50);
        borderColor = const Color(0xFF4CAF50);
        icon = Icons.check_circle;
        break;
      case 'completed':
        backgroundColor = const Color(0xFF4CAF50).withOpacity(0.15);
        textColor = const Color(0xFF4CAF50);
        borderColor = const Color(0xFF4CAF50);
        icon = Icons.check_circle;
        break;
      case 'cancelled':
        backgroundColor = const Color(0xFFC62828).withOpacity(0.15);
        textColor = const Color(0xFFC62828);
        borderColor = const Color(0xFFC62828);
        icon = Icons.cancel;
        break;
      case 'reschedule':
        backgroundColor = const Color(0xFF78909C).withOpacity(0.15);
        textColor = const Color(0xFF78909C);
        borderColor = const Color(0xFF78909C);
        icon = Icons.schedule;
        break;
      default:
        backgroundColor = Colors.grey[50]!;
        textColor = Colors.grey[700]!;
        borderColor = Colors.grey[200]!;
        icon = Icons.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor.withOpacity(0.4), width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null)
            Icon(icon, size: 13, color: textColor)
          else if (image != null)
            image,
          const SizedBox(width: 6),
          Text(
            status.toUpperCase(),
            style: GoogleFonts.poppins(
              color: textColor,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          if (showDropdown) ...[
            const SizedBox(width: 4),
            Icon(Icons.arrow_drop_down, size: 16, color: textColor),
          ],
        ],
      ),
    );
  }

  // Build status change dropdown
  Widget buildStatusChangeDialog(String currentStatus, String docId,
      String callType, BuildContext context, ActivityModel activity,
      {Widget? child}) {
    String actualStatus = (activity.calledStatus?.isNotEmpty == true &&
            activity.calledStatus != "-")
        ? activity.calledStatus!
        : currentStatus;

    final actualStatusUpper = actualStatus.toUpperCase();
    if (actualStatusUpper == 'CANCELLED' || actualStatusUpper == 'CANCEL') {
      return child ?? buildStatusChip(actualStatus, showDropdown: false);
    }

    return PopupMenuButton<String>(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
      elevation: 4,
      color: Colors.white,
      offset: const Offset(0, 32),
      child: child ?? buildStatusChip(actualStatus),
      onSelected: (newStatus) async {
        if (newStatus != actualStatus) {
          await _handleStatusSelection(
              newStatus, docId, callType, context, activity);
        }
      },
      itemBuilder: (context) {
        List<PopupMenuEntry<String>> items = [];

        // Check if Phone Order is Rescheduled or Cancelled - show Completed option
        bool isPhoneOrderRescheduledOrCancelled = callType.toUpperCase() ==
                'PHONEORDER' &&
            (activity.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED' ||
                activity.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED');

        // Check if it's a regular Phone Order or special call types - no Completed option
        bool isRestrictedCallType = (callType.toUpperCase() == 'PHONEORDER' &&
                !isPhoneOrderRescheduledOrCancelled) ||
            callType.toUpperCase() == 'SHIFT_LOCATION' ||
            callType.toUpperCase() == 'PRODUCT RETURN' ||
            callType.toUpperCase() == 'NEW_CUSTOMER' ||
            callType.toUpperCase() == 'SERVICE_REQUEST' ||
            callType.toUpperCase() == 'NEW_CONNECTION';

        if (isRestrictedCallType) {
          // Show only Pending and Attending (no Completed)
          if (actualStatus.toLowerCase() != 'pending') {
            items.add(
              PopupMenuItem(
                value: 'Pending',
                child: Row(
                  children: [
                    const Image(
                      image: AssetImage("assets/web/pending_icon.png"),
                      height: 14,
                      width: 14,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Pending',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFFFFA726),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          if (actualStatus.toLowerCase() != 'attending') {
            items.add(
              PopupMenuItem(
                value: 'Attending',
                child: Row(
                  children: [
                    Icon(Icons.person,
                        size: 16, color: const Color(0xFF7986CB)),
                    const SizedBox(width: 10),
                    Text(
                      'Attending',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF7986CB),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
        } else {
          // For TICKET, OTHERCALL, Rescheduled/Cancelled Phone Orders, and other call types
          // Show all three options including Completed
          if (actualStatus.toLowerCase() != 'pending') {
            items.add(
              PopupMenuItem(
                value: 'Pending',
                child: Row(
                  children: [
                    const Image(
                      image: AssetImage("assets/web/pending_icon.png"),
                      height: 14,
                      width: 14,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Pending',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFFFFA726),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          if (actualStatus.toLowerCase() != 'attending') {
            items.add(
              PopupMenuItem(
                value: 'Attending',
                child: Row(
                  children: [
                    Icon(Icons.person,
                        size: 16, color: const Color(0xFF7986CB)),
                    const SizedBox(width: 10),
                    Text(
                      'Attending',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF7986CB),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          if (actualStatus.toLowerCase() != 'completed') {
            items.add(
              PopupMenuItem(
                value: 'Completed',
                child: Row(
                  children: [
                    Icon(Icons.check_circle,
                        size: 16, color: const Color(0xFF4CAF50)),
                    const SizedBox(width: 10),
                    Text(
                      'Completed',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF4CAF50),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
        }

        return items;
      },
    );
  }

  // Handle status selection
  Future<void> _handleStatusSelection(String newStatus, String docId,
      String callType, BuildContext context, ActivityModel activity) async {
    if (newStatus == 'Completed') {
      _showRemarkDialog(docId, newStatus, callType, context, activity);
    } else {
      await changeStatus(docId, newStatus, callType, context);
    }
  }

  // Show dialog to enter remark
  void _showRemarkDialog(String docId, String newStatus, String callType,
      BuildContext context, ActivityModel activity) {
    remarkController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(
          'Enter Remark',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        content: TextField(
          controller: remarkController,
          decoration: InputDecoration(
            hintText: 'Enter your remark here...',
            hintStyle: GoogleFonts.poppins(fontSize: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                Text('Cancel', style: GoogleFonts.poppins(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () async {
              String remark = remarkController.text.trim();
              Navigator.pop(context);
              await changeStatus(docId, newStatus, callType, context,
                  remark: remark);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff008ED0),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child:
                Text('Submit', style: GoogleFonts.poppins(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // Change status method - Updates both CUSTOMER_LOGS and CUSTOMER_CARE_PENDING_TASKS
  Future<void> changeStatus(
      String docId, String newStatus, String callType, BuildContext context,
      {String? remark, ActivityModel? activity}) async {
    print(
        "ActivityLogsProvider changeStatus: docId=$docId, newStatus=$newStatus, callType=$callType");

    final pendingTasksProvider =
        Provider.of<PendingTasksProvider>(context, listen: false);

    String? originalStatus;
    String? originalAttendingBy;
    String? originalCalledBy;
    String? originalCalledDate;
    String? originalCalledTime;

    ActivityModel? task;
    bool isFromPendingList = false;

    try {
      // Find task from multiple sources (same logic as PendingTaskProviderNew)
      final taskIndex =
          pendingTasksProvider.pendingTaskList.indexWhere((t) => t.id == docId);

      if (taskIndex != -1) {
        task = pendingTasksProvider.pendingTaskList[taskIndex];
        isFromPendingList = true;
        print("Task found in pendingTaskList");
      } else {
        // Check in activityLogsList
        final logIndex = activityLogsList.indexWhere((t) => t.id == docId);
        if (logIndex != -1) {
          task = activityLogsList[logIndex];
          print("Task found in activityLogsList");
        } else {
          // Check in ThreeitemfilteractivityLogsList
          final filteredLogIndex =
              ThreeitemfilteractivityLogsList.indexWhere((t) => t.id == docId);
          if (filteredLogIndex != -1) {
            task = ThreeitemfilteractivityLogsList[filteredLogIndex];
            print("Task found in ThreeitemfilteractivityLogsList");
          }
        }
      }

      // Use parameter activity as last resort
      if (task == null && activity != null) {
        task = activity;
        print("Using activity parameter as task");
      }

      if (task == null) {
        print("Task not found anywhere: $docId");
        // Fallback: Only update CUSTOMER_LOGS
        await _updateOnlyCustomerLogs(docId, newStatus, context, remark);
        return;
      }

      // Store original values for rollback
      originalStatus = task.calledStatus;
      originalAttendingBy = task.attentingBy;
      originalCalledBy = task.calledBy;
      originalCalledDate = task.calledDate;
      originalCalledTime = task.calledTime;

      // Update local state immediately for optimistic UI
      await _updateLocalTaskState(task, newStatus, callType, context);

      // Show success message
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Status updated to $newStatus'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }

      // Update server (both CUSTOMER_LOGS and CUSTOMER_CARE_PENDING_TASKS)
      await _updateServerStatus(
          docId, newStatus, callType, pendingTasksProvider, context, task,
          remark: remark);

      // Refresh counts in background
      _refreshCountsInBackground(pendingTasksProvider, callType, task);
    } catch (e) {
      print("Error changing status in ActivityLogsProvider: $e");

      // Rollback local changes on failure
      if (task != null && originalStatus != null) {
        task.calledStatus = originalStatus;
        task.attentingBy = originalAttendingBy ?? "";
        task.calledBy = originalCalledBy ?? "";
        task.calledDate = originalCalledDate ?? "";
        task.calledTime = originalCalledTime ?? "";

        if (isFromPendingList) {
          pendingTasksProvider.notifyListeners();
        }
        notifyListeners();
      }

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to update status: $e"),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  // Fallback method to only update CUSTOMER_LOGS if task not found
  Future<void> _updateOnlyCustomerLogs(String docId, String newStatus,
      BuildContext context, String? remark) async {
    try {
      final now = DateTime.now().toLocal();
      final dateFormatter = DateFormat('yyyy-MM-dd');
      final timeFormatter = DateFormat('HH:mm:ss');

      final prefs = await SharedPreferences.getInstance();
      String userName = prefs.getString('user_name') ?? 'Unknown';

      Map<String, dynamic> updateData = {
        'CALLED_STATUS': newStatus.toUpperCase(),
        'CALLED_BY': userName,
        'CALLED_DATE': dateFormatter.format(now),
        'CALLED_TIME': timeFormatter.format(now),
      };

      if (remark != null && remark.isNotEmpty) {
        updateData['REMARK'] = remark;
      }

      await db.collection('CUSTOMER_LOGS').doc(docId).update(updateData);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Status updated to $newStatus'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      print("Error in _updateOnlyCustomerLogs: $e");
      rethrow;
    }
  }

  // Update local task state for optimistic UI
  // Future<void> _updateLocalTaskState(ActivityModel task, String newStatus,
  //     String callType, BuildContext context) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   String userName = prefs.getString('user_name') ?? 'Unknown';
  //
  //   final now = DateTime.now().toLocal();
  //   final dateFormatter = DateFormat('yyyy-MM-dd');
  //   final timeFormatter = DateFormat('HH:mm:ss');
  //
  //   if (newStatus == "Attending") {
  //     task.calledStatus = "ATTENDING";
  //     task.attentingBy = userName;
  //     task.calledBy = "";
  //   } else if (newStatus == "Pending") {
  //     task.calledStatus = "Pending";
  //     task.calledBy = "";
  //     task.attentingBy = "";
  //     task.calledDate = "";
  //     task.calledTime = "";
  //   } else if (newStatus == "Completed") {
  //     bool isPhoneOrderRescheduledOrCancelled =
  //         callType.toUpperCase() == 'PHONEORDER' &&
  //             (task.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED' ||
  //                 task.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED');
  //
  //     bool isRestrictedCallType = (callType.toUpperCase() == 'PHONEORDER' &&
  //             !isPhoneOrderRescheduledOrCancelled) ||
  //         callType.toUpperCase() == 'SHIFT_LOCATION' ||
  //         callType.toUpperCase() == 'PRODUCT RETURN' ||
  //         callType.toUpperCase() == 'NEW_CUSTOMER' ||
  //         callType.toUpperCase() == 'SERVICE_REQUEST' ||
  //         callType.toUpperCase() == 'NEW_CONNECTION' ||
  //         callType.toUpperCase() == 'OTHERCALL';
  //
  //     if (!isRestrictedCallType) {
  //       task.calledStatus = "Completed";
  //       task.calledBy = userName;
  //       task.calledDate = dateFormatter.format(now);
  //       task.calledTime = timeFormatter.format(now);
  //     }
  //   }
  //
  //   // Notify ActivityLogsProvider
  //   notifyListeners();
  //
  //   // Also notify PendingTasksProvider if task exists there
  //   try {
  //     final pendingTasksProvider =
  //         Provider.of<PendingTasksProvider>(context, listen: false);
  //     final pendingIndex = pendingTasksProvider.pendingTaskList
  //         .indexWhere((t) => t.id == task.id);
  //     if (pendingIndex != -1) {
  //       pendingTasksProvider.notifyListeners();
  //     }
  //   } catch (e) {
  //     print("PendingTasksProvider sync error: $e");
  //   }
  // }

  // Update server status in both CUSTOMER_LOGS and CUSTOMER_CARE_PENDING_TASKS

  Future<void> _updateLocalTaskState(ActivityModel task, String newStatus,
      String callType, BuildContext context) async {
    // ✅ Get prefs async BEFORE mutating — but don't let it block notifyListeners
    final prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString('user_name') ?? 'Unknown';

    final now = DateTime.now().toLocal();
    final dateFormatter = DateFormat('yyyy-MM-dd');
    final timeFormatter = DateFormat('HH:mm:ss');

    // ✅ Mutate the task fields
    if (newStatus == "Attending") {
      task.calledStatus = "ATTENDING";
      task.attentingBy = userName;
      task.calledBy = "";
    } else if (newStatus == "Pending") {
      task.calledStatus = "Pending";
      task.calledBy = "";
      task.attentingBy = "";
      task.calledDate = "";
      task.calledTime = "";
    } else if (newStatus == "Completed") {
      bool isPhoneOrderRescheduledOrCancelled =
          callType.toUpperCase() == 'PHONEORDER' &&
              (task.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED' ||
                  task.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED');

      bool isRestrictedCallType = (callType.toUpperCase() == 'PHONEORDER' &&
              !isPhoneOrderRescheduledOrCancelled) ||
          callType.toUpperCase() == 'SHIFT_LOCATION' ||
          callType.toUpperCase() == 'PRODUCT RETURN' ||
          callType.toUpperCase() == 'NEW_CUSTOMER' ||
          callType.toUpperCase() == 'SERVICE_REQUEST' ||
          callType.toUpperCase() == 'NEW_CONNECTION' ||
          callType.toUpperCase() == 'OTHERCALL';

      if (!isRestrictedCallType) {
        task.calledStatus = "Completed";
        task.calledBy = userName;
        task.calledDate = dateFormatter.format(now);
        task.calledTime = timeFormatter.format(now);
      }
    }

    // Mutate type-specific status fields so the UI updates immediately
    String statusUpper = newStatus.toUpperCase();
    if (callType.toUpperCase() == 'CALL_BACK') {
      task.calledStatus = newStatus;
    } else if (callType.toUpperCase() == 'TICKET') {
      task.otherCallStatus = statusUpper;
    } else if (callType.toUpperCase() == 'PHONEORDER') {
      task.phoneOrderDeliveryStatus = statusUpper;
    } else if (callType.toUpperCase() == 'SHIFT_LOCATION') {
      task.shiftedStatus = statusUpper;
    } else if (callType.toUpperCase() == 'MARK VACATION') {
      task.vacationStatus = statusUpper;
    } else if (callType.toUpperCase() == 'PRODUCT RETURN') {
      task.returnStatus = statusUpper;
    } else if (callType.toUpperCase() == 'OTHERCALL') {
      task.otherCallStatus = statusUpper;
    } else if (callType.toUpperCase() == 'NEW_CONNECTION' ||
        callType.toUpperCase() == 'SERVICE_REQUEST' ||
        callType.toUpperCase() == 'NEW CUSTOMER') {
      task.customerStatus = statusUpper;
    }

    // ✅ Replace the object in BOTH lists so Flutter detects the change
    final activityIndex = activityLogsList.indexWhere((t) => t.id == task.id);
    if (activityIndex != -1) {
      activityLogsList[activityIndex] = task;
    }

    final filteredIndex =
        ThreeitemfilteractivityLogsList.indexWhere((t) => t.id == task.id);
    if (filteredIndex != -1) {
      ThreeitemfilteractivityLogsList[filteredIndex] = task;
    }

    // ✅ Notify this provider immediately
    notifyListeners();

    // ✅ Sync PendingTasksProvider — replace object there too
    try {
      final pendingTasksProvider =
          Provider.of<PendingTasksProvider>(context, listen: false);
      final pendingIndex = pendingTasksProvider.pendingTaskList
          .indexWhere((t) => t.id == task.id);
      if (pendingIndex != -1) {
        pendingTasksProvider.pendingTaskList[pendingIndex] =
            task; // ✅ replace, not just notify
        pendingTasksProvider.notifyListeners();
      }
    } catch (e) {
      print("PendingTasksProvider sync error: $e");
    }
  }

  Future<void> _updateServerStatus(
      String docId,
      String newStatus,
      String callType,
      PendingTasksProvider pendingTasksProvider,
      BuildContext context,
      ActivityModel activity,
      {String? remark}) async {
    // Use the same _updateCompletionDataAcrossCollections from PendingTasksProvider
    // This updates both CUSTOMER_LOGS and CUSTOMER_CARE_PENDING_TASKS

    final prefs = await SharedPreferences.getInstance();
    String userID = prefs.getString('id') ?? 'Unknown';
    String userName = prefs.getString('user_name') ?? 'Unknown';
    final now = DateTime.now().toLocal();
    final dateFormatter = DateFormat('yyyy-MM-dd');
    final timeFormatter = DateFormat('HH:mm:ss');

    // Build update data based on status
    Map<String, dynamic> ticketData = {
      "CALLED_STATUS": newStatus,
    };

    if (newStatus == "Attending") {
      ticketData.addAll({
        "ATTENDED_BY": userName,
        "ATTENDED_BY_ID": userID,
        "ATTENDED_DATE": dateFormatter.format(now),
        "ATTENDED_TIME": timeFormatter.format(now),
      });
    } else if (newStatus == "Completed") {
      ticketData.addAll({
        "CALLED_BY": userName,
        "CALLED_BY_ID": userID,
        "COMPLETED_BY_NAME": userName,
        "COMPLETED_BY_ID": userID,
        "CALLED_DATE": dateFormatter.format(now),
        "CALLED_TIME": timeFormatter.format(now),
        "CALL_TYPE_STATUS": "COMPLETED",
      });
      if (remark != null && remark.isNotEmpty) {
        ticketData["CUSTOMER_CARE_COMPLETION_REMARK"] = remark;
      }
    } else if (newStatus == "Pending") {
      ticketData.addAll({
        "CALLED_BY": null,
        "CALLED_BY_ID": null,
        "CALLED_DATE": null,
        "CALLED_TIME": null,
        "ATTENDED_BY": null,
        "ATTENDED_BY_ID": null,
        "ATTENDED_DATE": null,
        "ATTENDED_TIME": null,
      });
    }

    // Call the same method that PendingTaskProviderNew uses
    await _updateCompletionDataAcrossCollections(
        docId, callType.toUpperCase(), ticketData);
  }

  // Same method as in PendingTasksProvider - updates all collections
  Future<void> _updateCompletionDataAcrossCollections(
      String docId, String callType, Map<String, dynamic> updateData) async {
    final db = FirebaseFirestore.instance;
    WriteBatch batch = db.batch();

    // 1. Universal Collections - ALWAYS UPDATED
    List<String> universalCollections = [
      'CUSTOMER_LOGS',
      'CUSTOMER_CARE_PENDING_TASKS',
      'CUSTOMER_CARE_LOGS',
    ];

    for (String coll in universalCollections) {
      batch.set(
        db.collection(coll).doc(docId),
        updateData,
        SetOptions(merge: true),
      );
    }

    // 2. Call-Type Specific Collections
    String type = callType.trim().toUpperCase();

    if (type == "TICKET") {
      batch.set(db.collection("TICKETS").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "PHONEORDER") {
      batch.set(db.collection("PHONE_ORDERS").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "OTHERCALL") {
      batch.set(db.collection("OTHERCALL").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "SERVICE_REQUEST") {
      batch.set(db.collection("SERVICE_REQUEST").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "PRODUCT RETURN") {
      batch.set(db.collection("PRODUCT RETURN").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "CALL_BACK") {
      batch.set(db.collection("CALL_BACK").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "MARK VACATION") {
      batch.set(db.collection("MARK VACATION").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "NEW_CONNECTION" || type == "NEW CUSTOMER") {
      batch.set(db.collection("ENQUIRIES").doc(docId), updateData,
          SetOptions(merge: true));
      batch.set(db.collection("FOC_REQUESTS").doc(docId), updateData,
          SetOptions(merge: true));
      batch.set(db.collection("CUSTOMERS").doc(docId), updateData,
          SetOptions(merge: true));
    } else if (type == "SHIFT_LOCATION") {
      batch.set(db.collection("SHIFT_LOCATION").doc(docId), updateData,
          SetOptions(merge: true));
    }

    await batch.commit();
  }

  // Refresh counts in background
  void _refreshCountsInBackground(PendingTasksProvider pendingTasksProvider,
      String callType, ActivityModel activity) {
    Future.delayed(const Duration(milliseconds: 500), () async {
      try {
        if (callType.toUpperCase() == 'PHONEORDER' &&
            activity.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED') {
          await pendingTasksProvider.fetchRescheduledOrdersStatusCounts();
          return;
        }

        if (callType.toUpperCase() == 'PHONEORDER' &&
            activity.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED') {
          await pendingTasksProvider.fetchCancelledOrdersStatusCounts();
          return;
        }

        switch (callType.toUpperCase()) {
          case 'PHONEORDER':
            await pendingTasksProvider.fetchAllPendingTaskPhoneOrderCount();
            await pendingTasksProvider.fetchAllPendingCallBackCount();
            break;
          case 'CALL_BACK':
            await pendingTasksProvider.fetchAllPendingCallBackCount();
            break;
          case 'TICKET':
            await pendingTasksProvider.fetchAllPendingTaskTicketRaisedCount();
            break;
          case 'SERVICE_REQUEST':
            await pendingTasksProvider.fetchAllPendingServiceRequestCount();
            break;
          case 'OTHERCALL':
            await pendingTasksProvider.fetchAllPendingOtherCallCount();
            break;
          case 'NEW_CUSTOMER':
            await pendingTasksProvider.fetchAllPendingTaskNewCustomerCount();
            break;
          case 'SHIFT_LOCATION':
            await pendingTasksProvider
                .fetchAllPendingTaskLocationShiftedCount();
            break;
          case 'PRODUCT RETURN':
            await pendingTasksProvider.fetchAllPendingReturnProductCount();
            break;
          case 'NEW_CONNECTION':
            await pendingTasksProvider.fetchAllPendingNewConnectionCount();
            break;
          case 'CANCELLED':
          case 'CANCELLED_ORDER':
            await pendingTasksProvider.fetchCancelledOrdersStatusCounts();
            break;
          case 'RESCHEDULED':
          case 'RESCHEDULED_ORDER':
            await pendingTasksProvider.fetchRescheduledOrdersStatusCounts();
            break;
        }
        await pendingTasksProvider.getPendingTasksHeaderCount();
      } catch (e) {
        print("Error refreshing counts in ActivityLogsProvider: $e");
      }
    });
  }

  TextEditingController activityLogsSearchController = TextEditingController();

  String? selectedActivityComplaintt;
  ValueNotifier<String?> selectedActivityComplaint =
      ValueNotifier<String?>(null);

  List<ComplaintModel> complaintCategoryList = [];

  void clearComplaintCategoryCache() {
    complaintCategoryList.clear();
    debugPrint("🧹 [CACHE CLEARED] Complaint category cache invalidated in ActivityLogsProvider");
  }

  Future<void> getComplaintCategory({bool forceRefresh = false}) async {
    if (!forceRefresh && complaintCategoryList.isNotEmpty) {
      debugPrint("⚡ [CACHE HIT] Returning cached complaint categories in ActivityLogsProvider");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getComplaintCategory',
    );
    db
        .collection("COMPLAINT_CATEGORY")
        .orderBy("ADDED_DATE", descending: true)
        .get()
        .then(
      (value) {
        session.trackRead('COMPLAINT_CATEGORY', 'get', value.docs.length);
        if (value.docs.isNotEmpty) {
          complaintCategoryList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> complaint = element.data();
            complaintCategoryList.add(ComplaintModel(
                element.id, complaint["COMPLAINT"].toString() ?? "", false));
          }
          notifyListeners();
        }
      },
    ).whenComplete(() {
      session.end();
    });
  }

  /// Fetch regions
  List<RegionModel> activityRegionList = [];
  List<String> routeList = [];
  final Map<String, List<String>> _cachedRoutesByRegion = {};
  ValueNotifier<String?> selectedActivityRegion = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityRoute = ValueNotifier<String?>(null);

  String? selectedActivityRegionn;
  String? selectedActivityRoutee;

  void clearActivityRegionsCache() {
    activityRegionList.clear();
    debugPrint("🧹 [CACHE CLEARED] Activity regions cache invalidated in ActivityLogsProvider");
  }

  void clearRoutesByRegionCache() {
    _cachedRoutesByRegion.clear();
    routeList.clear();
    debugPrint("🧹 [CACHE CLEARED] Routes by region cache invalidated in ActivityLogsProvider");
  }

  Future<void> fetchActivityRegions({bool forceRefresh = false}) async {
    if (!forceRefresh && activityRegionList.isNotEmpty) {
      debugPrint("⚡ [CACHE HIT] Returning cached activity regions in ActivityLogsProvider");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchActivityRegions',
    );
    try {
      var snapshot = await db.collection("REGIONS").get();

      session.trackRead('REGIONS', 'get', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        activityRegionList.clear();
        for (var doc in snapshot.docs) {
          Map<String, dynamic> regionData = doc.data();
          activityRegionList.add(
            RegionModel(
                doc.id, regionData["REGION_NAME"].toString() ?? "", false),
          );
        }
      }
      notifyListeners();
    } catch (e) {
      print("Error in fetchActivityRegions: $e");
    } finally {
      session.end();
    }
  }

  /// Fetch routes based on the selected region
  Future<void> fetchRoutesByRegion(String regionName, {bool forceRefresh = false}) async {
    if (regionName.isEmpty) {
      print("No region selected, no routes to display");
      return;
    }
    if (!forceRefresh && _cachedRoutesByRegion.containsKey(regionName)) {
      debugPrint("⚡ [CACHE HIT] Returning cached routes for region $regionName in ActivityLogsProvider");
      routeList = List.from(_cachedRoutesByRegion[regionName]!);
      selectedActivityRoute.value = null;
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegion',
    );
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();

      session.trackRead('ROUTES', 'get', querySnapshot.docs.length);

      routeList.clear();
      for (var doc in querySnapshot.docs) {
        String routeNo = doc.data()["ROUTE_NO"];
        routeList.add(routeNo);
      }

      _cachedRoutesByRegion[regionName] = List.from(routeList);
      print("Routes for region $regionName: $routeList");
      // Reset the selected route to avoid inconsistencies
      selectedActivityRoute.value = null;
      notifyListeners(); // Update the UI
    } catch (e) {
      print("Error fetching routes for region $regionName: $e");
    }finally{
      session.end();
    }
  }

  String selectedComplaint = "";
  int activityLogsPageSize = 20;
  final Map<String, int> _cachedActivityLogCounts = {};
  DocumentSnapshot? activityLogsLastDocument;
  List<List<DocumentSnapshot>> activityLogsPages = [];
  int activityLogsCurrentPageIndex = -1;
  bool isLoadingFetchactivityLogs = false;
  int activityLogsDocCount = 0;
  List<ActivityModel> activityLogsList = [];
  List<ActivityModel> filteractivityLogsList = [];
  List<ActivityModel> ThreeitemfilteractivityLogsList = [];
  final FirebaseFirestore db = FirebaseFirestore.instance;

  ValueNotifier<String?> selectedActivityLogsRegion =
      ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityLogsRoute =
      ValueNotifier<String?>(null);

  // Filter variables
  DateTime? fromDate;
  DateTime? toDate;
  String? selectedWeek;
  String? selectedMonth;
  String? selectedRegion;
  String? selectedRoute;

  // Date range for week/month filters
  DateTime? weekStart;
  DateTime? weekEnd;
  DateTime? monthStart;
  DateTime? monthEnd;

  void setActivityAllDate(dynamic args) {
    fromDate = args.value.startDate;
    toDate = args.value.endDate;
    notifyListeners();
  }

  void setActivityAllDateClear() {
    fromDate = null;
    toDate = null;
    selectedWeek = "Select Week";
    selectedMonth = "Select Month";
    notifyListeners();
  }

  // Firestore instance

  // Methods to set filter values
  void setFromDate(DateTime? date) {
    fromDate = date;
    notifyListeners();
  }

  void setToDate(DateTime? date) {
    toDate = date;
    notifyListeners();
  }

  void setSelectedWeek(String? week, {DateTime? start, DateTime? end}) {
    selectedWeek = week;
    weekStart = start;
    weekEnd = end;
    notifyListeners();
  }

  void setSelectedMonth(String? month, {DateTime? start, DateTime? end}) {
    selectedMonth = month;
    monthStart = start;
    monthEnd = end;
    notifyListeners();
  }

  void setSelectedRegion(String? region) {
    selectedRegion = region;
    notifyListeners();
  }

  void setSelectedRoute(String? route) {
    selectedRoute = route;
    notifyListeners();
  }

  // Date picker methods
  Future<void> selectCusFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: fromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setFromDate(picked);
    }
  }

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
  Future<void> selectCusToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: toDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setToDate(picked);
    }
  }

  void selectCusWeekDate(String option) {
    print(option);
    selectedWeek = option;
    if (selectedWeek != "Select Week") {
      List<String> dates = selectedWeek!.split(" To ");
      DateFormat dateFormat = DateFormat("dd-MM-yyyy");
      fromDate = dateFormat.parse(dates[0]);
      DateTime parsedEndDate = dateFormat.parse(dates[1]);
      toDate = DateTime(
        parsedEndDate.year,
        parsedEndDate.month,
        parsedEndDate.day,
        23,
        59,
        59,
      );
    } else {
      if (selectedCustomerID.isNotEmpty) {
        fromDate = null;
        toDate = null;
      } else {
        fromDate = DateTime.now().subtract(const Duration(days: 180));
        toDate = DateTime.now();
      }
    }
    print(fromDate);
    print(toDate);
    print("wifhwfweuwe");
    notifyListeners();
    // fetchInitialCustomerReports();
  }

  void weekClear() {
    selectedMonth = "Select Month";

    notifyListeners();
  }

  void monthClear() {
    selectedWeek = "Select Week";

    notifyListeners();
  }

  List<String> dateRanges = [];
  String? _selectedDateRange;

  String? get selectedDateRange => _selectedDateRange;

  void _generateDateRangesForCurrentMonth() {
    DateTime now = DateTime.now();
    int daysInMonth = DateTime(now.year, now.month + 1, 0).day;

    dateRanges = [];
    for (int i = 1; i <= daysInMonth; i += 7) {
      DateTime customerStartDate = DateTime(now.year, now.month, i);
      DateTime customerEndDate = DateTime(
        now.year,
        now.month,
        (i + 6 > daysInMonth) ? daysInMonth : i + 6,
      );
      dateRanges.add(
        '${DateFormat('dd-MM-yyyy').format(customerStartDate)} To ${DateFormat('dd-MM-yyyy').format(customerEndDate)}',
      );
    }
    dateRanges.insert(0, "Select Week");
    notifyListeners();
  }

  void selectMonth(String month) {
    selectedMonth = month;
    if (selectedMonth == "Select Month") {
      if (selectedCustomerID.isNotEmpty) {
        fromDate = null;
        toDate = null;
      } else {
        fromDate = DateTime.now().subtract(const Duration(days: 180));
        toDate = DateTime.now();
      }
    } else {
      int monthIndex = _getMonthIndex(month);
      fromDate = DateTime(DateTime.now().year, monthIndex, 1);
      toDate = DateTime(DateTime.now().year, monthIndex + 1, 0);
    }

    // showSelectedDate1=formatter.format(startDate!);
    // showSelectedDate2=formatter.format(endDate!);

    notifyListeners();
  }

  int _getMonthIndex(String month) {
    List<String> months = [
      // "Select Month",
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months.indexOf(month) + 1;
  }

  Future<void> selectCusMonthDate(BuildContext context) async {
    // Define months
    final months = [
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
    final now = DateTime.now();
    final year = now.year;
    List<String> monthOptions = [];
    List<Map<String, DateTime>> monthRanges = [];

    // Generate month options up to the current month
    for (int i = 0; i < months.length; i++) {
      DateTime monthStart = DateTime(year, i + 1, 1);
      DateTime monthEnd = DateTime(year, i + 2, 0); // Last day of the month

      // Only include months up to the current month
      if (monthStart.isBefore(now) || monthStart.month == now.month) {
        monthOptions.add("${months[i]} $year");
        monthRanges.add({
          'start': monthStart,
          'end': monthEnd,
        });
      }
    }

    // Show dialog with dropdown
    String? selected = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            String? tempSelectedMonth;
            return AlertDialog(
              title: const Text("Select Month"),
              content: DropdownButton<String>(
                value: tempSelectedMonth,
                hint: const Text("Select a month"),
                isExpanded: true,
                items: monthOptions.map((String month) {
                  return DropdownMenuItem<String>(
                    value: month,
                    child: Text(month),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    tempSelectedMonth = newValue;
                  });
                },
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(tempSelectedMonth);
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      },
    );

    if (selected != null) {
      int monthIndex = monthOptions.indexOf(selected);
      setSelectedMonth(
        selected,
        start: monthRanges[monthIndex]['start'],
        end: monthRanges[monthIndex]['end'],
      );
    }
  }

  String selectedCustomerID = "";
  String selectedCustomerCode = "";
  String selectedCustomerRegion = "";
  String selectedCustomerRouteId = "";
  String selectedCustomerRouteNO = "";
  String selectedCustomerRouteName = "";
  String selectedCustomerPrice = "";
  int selectedCustomerDsrBottles = 0;

  void clearSelectedCustomer() {
    selectedCustomerID = "";
    selectedCustomerCode = "";
    selectedCustomerRegion = "";
    selectedCustomerRouteId = "";
    selectedCustomerRouteNO = "";
    selectedCustomerRouteName = "";
    selectedCustomerPrice = "";
    selectedCustomerDsrBottles = 0;
    notifyListeners();
  }

  getCustomerDsrCount(String custId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerDsrCount',
    ); 
    try {
      final doc = await FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .doc(custId) // Pass the document ID of the customer
          .get();

      session.trackRead('CUSTOMERS', 'doc', 1);

      if (doc.exists) {
        final data = doc.data();
        if (data != null) {
          if (data.containsKey('DSR_BOTTLES')) {
            selectedCustomerDsrBottles = (data['DSR_BOTTLES'] as num).toInt();
          }
          if (data.containsKey('CUSTOMER_CODE')) {
            selectedCustomerCode = (data['CUSTOMER_CODE'] ?? '').toString();
          }
        }
      }
    } catch (e) {
      print("Error fetching DSR_BOTTLES: $e");
    }
    notifyListeners();
    session.end();
  }

  bool isActivityLogsFilterActive = false;

  Query<Map<String, dynamic>> _buildFilteredQuery(String callType) {
    Query<Map<String, dynamic>> query = db.collection("CUSTOMER_LOGS");

    if (callType != "" && callType != "ALL") {
      query = query.where("CALL_TYPE", isEqualTo: callType);
    }

    if (callType == "MARK VACATION") {
      query = query.where("VACATION_STATUS", isNotEqualTo: "CANCELLED");
    }

    if (selectedCustomerID != "") {
      query = query.where("CUSTOMER_ID", isEqualTo: selectedCustomerID);
    }

    if (activityLogsSearchController.text.isNotEmpty) {
      String searchText =
          activityLogsSearchController.text.trim().toLowerCase();
      query = query.where(
        "SEARCHABLE_FIELD",
        arrayContainsAny: [searchText],
      );
    }

    // Apply date range filters if they exist
    if (fromDate != null) {
      query = query.where("CREATED_AT", isGreaterThanOrEqualTo: fromDate);
    }
    if (toDate != null) {
      // Ensure toDate includes the full day by setting it to 23:59:59
      DateTime endOfDay =
          DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
      query = query.where("CREATED_AT", isLessThanOrEqualTo: endOfDay);
    }

    // Apply region filter if set
    if (selectedPendingTaskRegion.value != null &&
        selectedPendingTaskRegion.value!.isNotEmpty &&
        selectedPendingTaskRegion.value != "Select Region") {
      query = query.where("REGION", isEqualTo: selectedPendingTaskRegion.value);
    }

    // Apply route filter if set
    if (selectedPendingTaskRoute.value != null &&
        selectedPendingTaskRoute.value!.isNotEmpty &&
        selectedPendingTaskRoute.value != "Select Route") {
      query = query.where("ROUTE", isEqualTo: selectedPendingTaskRoute.value);
    }

    return query;
  }

  Future<void> applyInitalActivityLogs(String callType) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'applyInitalActivityLogs',
    );
    print("activity logs function called" + callType);
    print("toDate: $toDate");
    print("selectedRegion: $selectedRegion");
    print("selectedRoute: $selectedRoute");

    isLoadingFetchactivityLogs = true;
    notifyListeners();

    try {
      // Base query for the collection
      Query<Map<String, dynamic>> collectionRef = _buildFilteredQuery(callType);

      isActivityLogsFilterActive =
          activityLogsSearchController.text.isNotEmpty ||
              fromDate != null ||
              toDate != null ||
              (selectedPendingTaskRegion.value != null &&
                  selectedPendingTaskRegion.value!.isNotEmpty &&
                  selectedPendingTaskRegion.value != "Select Region") ||
              (selectedPendingTaskRoute.value != null &&
                  selectedPendingTaskRoute.value!.isNotEmpty &&
                  selectedPendingTaskRoute.value != "Select Route");

      // Final query with ordering and pagination
      var query = collectionRef
          .orderBy("CREATED_AT", descending: true)
          .limit(activityLogsPageSize);

      // Get the total count of documents matching the filter with caching
      final String cacheKey = "$callType:${selectedPendingTaskRegion.value}:${selectedPendingTaskRoute.value}:${fromDate?.toIso8601String()}:${toDate?.toIso8601String()}";
      if (_cachedActivityLogCounts.containsKey(cacheKey)) {
        activityLogsDocCount = _cachedActivityLogCounts[cacheKey]!;
        print("🚀 [CUSTOMER_LOGS COUNT CACHE HIT] Reusing cached count: $activityLogsDocCount for key '$cacheKey'");
      } else {
        final countQuery = collectionRef.count();
        final snapshot = await countQuery.get();
        session.trackRead('CUSTOMER_LOGS', 'count', snapshot.count!);
        activityLogsDocCount = snapshot.count!;
        _cachedActivityLogCounts[cacheKey] = activityLogsDocCount;
        print("🔥 [CUSTOMER_LOGS COUNT FIRESTORE READ] Count fetched: $activityLogsDocCount for key '$cacheKey'");
      }
      notifyListeners();

      // Execute the query
      final value1 = await query.get();
      session.trackRead('CUSTOMER_LOGS', 'get', value1.docs.length);
      
      if (value1.docs.isNotEmpty) {
        print("Fetched ${value1.docs.length} documents with applied filters");
        activityLogsPages.clear();
        activityLogsList.clear();
        filteractivityLogsList.clear();
        activityLogsPages = [value1.docs];
        activityLogsCurrentPageIndex = 1;
        activityLogsLastDocument = value1.docs.last;
        processFetchedActivities(value1.docs);
      } else {
        activityLogsPages.clear();
        activityLogsCurrentPageIndex = 0;
        activityLogsLastDocument = null;
        activityLogsList.clear();
        filteractivityLogsList.clear();

        print("No documents found with the applied filters");
      }
    } catch (e) {
      print("Unable to fetch the activities with filters: $e");
    } finally {
      isLoadingFetchactivityLogs = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> applyInitalActivityLogsAll() async {
    await applyInitalActivityLogs("ALL");
  }

  Future<void> fetchActivityAtPage(int pageIndex, String callType) async {
    if (pageIndex < 0 ||
        pageIndex >= (activityLogsDocCount / activityLogsPageSize).ceil()) {
      return;
    }
    isLoadingFetchactivityLogs = true;
    notifyListeners();

    if (pageIndex < activityLogsPages.length) {
      activityLogsCurrentPageIndex = pageIndex + 1;
      processFetchedActivities(activityLogsPages[pageIndex]);
      isLoadingFetchactivityLogs = false;
      notifyListeners();
      return;
    }

    for (int i = activityLogsPages.length; i <= pageIndex; i++) {
      await fetchNextActivity(callType);
    }

    if (pageIndex < activityLogsPages.length) {
      activityLogsCurrentPageIndex = pageIndex + 1;
      processFetchedActivities(activityLogsPages[pageIndex]);
    }
    isLoadingFetchactivityLogs = false;
    notifyListeners();
  }

  // Future<void> fetchNextActivity(String callType) async {
  //   print("Next activity fetch started");
  //
  //   // Check if we've reached the total number of pages
  //   int totalPages = (activityLogsDocCount / activityLogsPageSize).ceil();
  //   if (activityLogsCurrentPageIndex >= totalPages) {
  //     print("Reached end of pages");
  //     return;
  //   }
  //
  //   isLoadingFetchactivityLogs = true;
  //   notifyListeners();
  //
  //   try {
  //     // Use startAfterDocument to ensure we get the next set of documents
  //     dynamic query = db
  //         .collection("CUSTOMER_LOGS")
  //         .where("CALL_TYPE", isEqualTo: callType)
  //         .orderBy("CREATED_AT", descending: true)
  //         .startAfterDocument(activityLogsLastDocument!)
  //         .limit(activityLogsPageSize);
  //
  //     final value1 = await query.get();
  //
  //     if (value1.docs.isNotEmpty) {
  //       // Add the new page of documents to activityLogsPages
  //       activityLogsPages.add(value1.docs);
  //
  //       // Update the last document for subsequent pagination
  //       activityLogsLastDocument = value1.docs.last;
  //
  //       // Increment current page index
  //       activityLogsCurrentPageIndex++;
  //
  //       // Process the new documents, replacing the existing data
  //       processFetchedActivities(value1.docs);
  //
  //       print(
  //           "Fetched ${value1.docs.length} documents for page $activityLogsCurrentPageIndex");
  //     } else {
  //       print("No more documents to load");
  //     }
  //   } catch (error) {
  //     print("Failed to fetch next activity: $error");
  //   } finally {
  //     isLoadingFetchactivityLogs = false;
  //     notifyListeners();
  //   }
  // }
  Future<void> fetchNextActivity(String callType) async {
     final session = FirestoreLogger.I.startSession(
      functionName: 'fetchNextActivity',
    );
    print(
        "Fetching next activity for page ${activityLogsCurrentPageIndex + 1}, callType: $callType");
    int totalPages = (activityLogsDocCount / activityLogsPageSize).ceil();
    print(
        "Total pages: $totalPages, Doc count: $activityLogsDocCount, Page size: $activityLogsPageSize");

    if (activityLogsCurrentPageIndex >= totalPages) {
      print("Reached end of pages");
      return;
    }

    isLoadingFetchactivityLogs = true;
    notifyListeners();

    try {
      Query<Map<String, dynamic>> collectionRef = _buildFilteredQuery(callType);
      var query = collectionRef
          .orderBy("CREATED_AT", descending: true)
          .startAfterDocument(activityLogsLastDocument!)
          .limit(activityLogsPageSize);

      final value1 = await query.get();
      session.trackRead('CUSTOMER_LOGS', 'get', value1.docs.length);
      print("Fetched ${value1.docs.length} documents");

      if (value1.docs.isNotEmpty) {
        activityLogsPages.add(value1.docs);
        activityLogsLastDocument = value1.docs.last;
        activityLogsCurrentPageIndex++;
        print(
            "Updated page index: $activityLogsCurrentPageIndex, Last document: ${activityLogsLastDocument!.id}");
        processFetchedActivities(value1.docs);
      } else {
        print("No more documents to load");
      }
    } catch (error) {
      print("Failed to fetch next activity: $error");
    } finally {
      isLoadingFetchactivityLogs = false;
      notifyListeners();
      session.end();
    }
  }

  void fetchPreviousActivity() {
    print("Previous activity");

    // Ensure we don't go below the first page
    if (activityLogsCurrentPageIndex <= 1) return;

    // Decrement page index
    activityLogsCurrentPageIndex--;

    // Clear existing list
    activityLogsList.clear();
    filteractivityLogsList.clear();

    // If we have the page in our loaded pages, use it
    if (activityLogsPages.isNotEmpty &&
        activityLogsCurrentPageIndex - 1 < activityLogsPages.length) {
      // Update last document to the last document of the previous page
      activityLogsLastDocument =
          activityLogsPages[activityLogsCurrentPageIndex - 1].last;

      // Process the documents for this page, replacing existing data
      processFetchedActivities(
          activityLogsPages[activityLogsCurrentPageIndex - 1]);
    }

    notifyListeners();
  }

  // void processFetchedActivities(List<DocumentSnapshot> docs) {
  //
  //   activityLogsList.clear();
  //   filteractivityLogsList.clear();
  //
  //   // Calculate the start serial number
  //   int startSerialNumber = (activityLogsCurrentPageIndex - 1) * activityLogsPageSize + 1;
  //
  //   for (int i = 0; i < docs.length; i++) {
  //     print("Processing document ${i + 1}/${docs.length}");
  //     var doc = docs[i];
  //     Map<String, dynamic> map = doc.data() as Map<String, dynamic>;
  //
  //     // Handle CREATED_AT
  //     String createdAt = "-";
  //     if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
  //       createdAt = (map["CREATED_AT"] as Timestamp).toDate().toString();
  //     }
  //     // Handle CREATED_AT as DateTime
  //     DateTime createdAtDateTime = DateTime.now(); // Default to current time if null
  //     if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
  //       createdAtDateTime = (map["CREATED_AT"] as Timestamp).toDate();
  //     }
  //
  //     // Handle TIME
  //     String formattedTime = "-";
  //     if (map["TIME"] != null && map["TIME"] is String) {
  //       try {
  //         DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
  //         formattedTime = DateFormat('hh:mm a').format(parsedTime);
  //       } catch (e) {
  //         formattedTime = map["TIME"];
  //       }
  //     }
  //
  //     // Handle DATE
  //     String formattedDate = "-";
  //     if (map["DATE"] != null) {
  //       if (map["DATE"] is Timestamp) {
  //         formattedDate = DateFormat('dd-MM-yyyy').format((map["DATE"] as Timestamp).toDate());
  //       } else if (map["DATE"] is String) {
  //         try {
  //           DateTime parsedDate = DateTime.parse(map["DATE"]);
  //           formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //         } catch (e) {
  //           formattedDate = map["DATE"];
  //         }
  //       }
  //     }
  //
  //     // Handle VACATION_FROM
  //     String formattedVacationFromDate = "-";
  //     if (map["VACATION_FROM"] != null) {
  //       if (map["VACATION_FROM"] is Timestamp) {
  //         formattedVacationFromDate = DateFormat('dd-MM-yyyy').format((map["VACATION_FROM"] as Timestamp).toDate());
  //       } else if (map["VACATION_FROM"] is String) {
  //         try {
  //           DateTime parsedDate = DateTime.parse(map["VACATION_FROM"]);
  //           formattedVacationFromDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //         } catch (e) {
  //           formattedVacationFromDate = map["VACATION_FROM"];
  //         }
  //       }
  //     }
  //
  //     // Handle VACATION_TO
  //     String formattedVacationToDate = "-";
  //     if (map["VACATION_TO"] != null) {
  //       if (map["VACATION_TO"] is Timestamp) {
  //         formattedVacationToDate =
  //             DateFormat('dd-MM-yyyy').format((map["VACATION_TO"] as Timestamp).toDate());
  //       } else if (map["VACATION_TO"] is String) {
  //         try {
  //           DateTime parsedDate = DateTime.parse(map["VACATION_TO"]);
  //           formattedVacationToDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //         } catch (e) {
  //           formattedVacationToDate = map["VACATION_TO"];
  //         }
  //       }
  //     }
  //
  //     // Handle SHIFTING_DATE
  //     String shiftedDate = "-";
  //     if (map["SHIFTING_DATE"] != null) {
  //       if (map["SHIFTING_DATE"] is Timestamp) {
  //         shiftedDate = DateFormat('dd-MM-yyyy').format((map["SHIFTING_DATE"] as Timestamp).toDate());
  //       } else if (map["SHIFTING_DATE"] is String) {
  //         try {
  //           DateTime parsedDate = DateTime.parse(map["SHIFTING_DATE"]);
  //           shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //         } catch (e) {
  //           shiftedDate = map["SHIFTING_DATE"];
  //         }
  //       }
  //     }
  //
  //     String formattedNextDeliveryDate = "-";
  //     if (map["VACATION_NEXT_DELIVERY_DATE"] != null) {
  //       if (map["VACATION_NEXT_DELIVERY_DATE"] is Timestamp) {
  //         formattedNextDeliveryDate = DateFormat('dd-MM-yyyy')
  //             .format((map["VACATION_NEXT_DELIVERY_DATE"] as Timestamp).toDate());
  //       } else if (map["VACATION_NEXT_DELIVERY_DATE"] is String) {
  //         try {
  //           DateTime parsedDate = DateTime.parse(map["VACATION_NEXT_DELIVERY_DATE"]);
  //           formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //         } catch (e) {
  //           formattedNextDeliveryDate = map["VACATION_NEXT_DELIVERY_DATE"]; // Fallback if parsing fails
  //         }
  //       }
  //     }
  //
  //
  //     // Counters for products
  //     int newCustomerFiveGallonTotal = 0;
  //     int existingCustomerFiveGallonTotal = 0;
  //     int newCustomerMiniDispenserTotal = 0;
  //     int existingCustomerMiniDispenserTotal = 0;
  //     int bottleRack = 0;
  //     int hotcoolDispenser = 0;
  //     int miniDispenserCount = 0;
  //
  //     // Get customer status
  //     String callType = map["CALL_TYPE"]?.toString().toUpperCase() ?? "EXISTING CUSTOMER";
  //
  //     // Handle FIVE_GALLON_BOTTLE
  //     int fiveGallonCount = 0;
  //     if (map.containsKey("FIVE_GALLON_BOTTLE") && map["FIVE_GALLON_BOTTLE"] is Map) {
  //       var fiveGallonData = map["FIVE_GALLON_BOTTLE"] as Map;
  //       fiveGallonCount = int.tryParse(fiveGallonData["TOTAL_COUNT"]?.toString() ?? "0") ?? 0;
  //       if (callType == "NEW CUSTOMER") {
  //         newCustomerFiveGallonTotal += fiveGallonCount;
  //       } else {
  //         existingCustomerFiveGallonTotal += fiveGallonCount;
  //       }
  //     }
  //
  //     // Handle PRODUCTS
  //     if (map.containsKey("PRODUCTS") && map["PRODUCTS"] is Map) {
  //       var products = map["PRODUCTS"] as Map;
  //       products.forEach((key, value) {
  //         String lowerKey = key.toString().toLowerCase();
  //         if (value is Map && value.containsKey("QUANTITY")) {
  //           int quantity = int.tryParse(value["QUANTITY"]?.toString() ?? "0") ?? 0;
  //
  //           // Mini Dispenser
  //           if (lowerKey.contains("mini") && lowerKey.contains("dispenser")) {
  //             miniDispenserCount = quantity;
  //             if (callType == "NEW CUSTOMER") {
  //               newCustomerMiniDispenserTotal += quantity;
  //             } else {
  //               existingCustomerMiniDispenserTotal += quantity;
  //             }
  //           }
  //           // Hot and Cool Dispenser
  //           else if (lowerKey.contains("hot") && lowerKey.contains("cool")) {
  //             hotcoolDispenser = quantity;
  //           }
  //           // Bottle Rack
  //           else if (lowerKey.contains("bottle") && lowerKey.contains("rack")) {
  //             bottleRack = quantity;
  //           }
  //         }
  //       });
  //     }
  //
  //     // Handle DELIVERY_DATE
  //     String deliveryDate = "-";
  //     if (map["DELIVERY_DATE"] != null) {
  //       deliveryDate = map["DELIVERY_DATE"]?.toString() ?? "-"; // Fixed typo: DELIVARY_DATE
  //     }
  //
  //     // Handle URGENT_ORDER
  //     bool isUrgentOrder = map["URGENT_ORDER"]?.toString().toLowerCase() == "yes";
  //
  //     // Handle PRODUCTS for SelectedProduct
  //     List<SelectedProduct> selectedProductsForCC = [];
  //     if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
  //       Map<String, dynamic> productsMap = Map<String, dynamic>.from(map["PRODUCTS"]);
  //       productsMap.forEach((productId, productData) {
  //         if (productData is Map) {
  //           selectedProductsForCC.add(
  //             SelectedProduct.fromMap(productId, Map<String, dynamic>.from(productData)),
  //           );
  //         }
  //       });
  //     }
  //
  //     // Handle image
  //     String? imageUrl;
  //     Uint8List? imageBytes;
  //     if (map["image"] != null) {
  //       try {
  //         if (map["image"] is Blob) {
  //           imageBytes = (map["image"] as Blob).bytes;
  //         } else if (map["image"] is String) {
  //           imageUrl = map["image"];
  //         }
  //       } catch (e) {
  //         print("Error handling image data: $e");
  //       }
  //     }
  //
  //     // Handle PHONE_ORDER_DELIVERY_DATE
  //     String phoneOrderDeliveryDate = "-";
  //     if (map["PHONE_ORDER_DELIVERY_DATE"] != null && map["PHONE_ORDER_DELIVERY_DATE"] is Timestamp) {
  //       phoneOrderDeliveryDate = (map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp).toDate().toString();
  //     }
  //
  //     // Handle other fields with null safety
  //     String calledStatus = map["CALLED_STATUS"]?.toString() ?? "-";
  //     String calledBy = map["CALLED_BY"]?.toString() ?? "-";
  //     String calledDate = map["CALLED_DATE"]?.toString() ?? "-";
  //     String calledTime = map["CALLED_TIME"]?.toString() ?? "-";
  //     String subIssue = map["SUB_ISSUE"]?.toString() ?? "-";
  //     String subDetaiIssue = map["SUB_DETAILS_ISSUE"]?.toString() ?? "-";
  //     String mainIssue = map["MAIN_ISSUE"]?.toString() ?? "-";
  //     String phoneOrderStatus = map["PHONE_ORDER_STATUS"]?.toString() ?? "-";
  //     String phoneOrderPaymentStatus = map["PHONE_ORDER_PAYMENT_STATUS"]?.toString() ?? "-";
  //     double shiftLocLat =(map["SHIFTED_STREET_LAT"]) ??0;
  //     double shiftLocLong =(map["SHIFTED_STREET_LONG"]) ??0;
  //     String shiftedStatus = map["SHIFTED_STATUS"]?.toString() ?? "-";
  //     String addedByRegion = map["ADDED_BY_REGION"]?.toString() ?? "-";
  //     String addedByRoute = map["ADDED_BY_ROUTE"]?.toString() ?? "-";
  //     String addedByCustomerType = map["ADDED_BY_CUSTOMER_TYPE"]?.toString() ?? "-";
  //     String addedByCustomerName = map["ADDED_BY_CUSTOMER_NAME"]?.toString() ?? "-";
  //     String addedByBuildingName = map["ADDED_BY_BUILDING_NAME"]?.toString() ?? "-";
  //
  //
  //     print(phoneOrderPaymentStatus+"assssssssdddwwwwwwwwwwwwww");
  //
  //     // Add to activityLogsList
  //     activityLogsList.add(ActivityModel(
  //       startSerialNumber + i,
  //       doc.id,
  //       map["CALL_TYPE"]?.toString() ?? "-",
  //       map["COMPLAINT_BRIEF"]?.toString() ?? "-",
  //       createdAt,
  //       map["CUSTOMER_ID"]?.toString() ?? "-",
  //       map["CUSTOMER_MESSAGE"]?.toString() ?? "-",
  //       map["CUSTOMER_NAME"]?.toString() ?? "-",
  //         map["CUSTOMER_PHONE_NUMBERS"],
  //       map["REGION"]?.toString() ?? "-",
  //       map["ROUTE"]?.toString() ?? "-",
  //       formattedDate,
  //       map["FORWARDED_BY_ID"]?.toString() ?? "-",
  //       map["ADDED_BY_NAME"]?.toString() ?? "-",
  //       map["ISSUE"]?.toString() ?? "-",
  //       map["ROLE"]?.toString() ?? "-",
  //       formattedTime,
  //       map["BUILDING_NAME"]?.toString() ?? "-",
  //       map["CUSTOMER_CATEGORY"]?.toString() ?? "-",
  //       map["DELIVARY_DAY"]?.toString() ?? "-",
  //       map["FLOOR"]?.toString() ?? "-",
  //       map["ROOM_NUMBER"]?.toString() ?? "-",
  //       formattedVacationFromDate,
  //       formattedVacationToDate,
  //       map["ASSIGNED_TO"]?.toString() ?? "-",
  //       map["DELIVERY_DAY"]?.toString() ?? "-",
  //       map["DSR_IN_SHIFT"]?.toString() ?? "-",
  //       map["LAND_MARK"]?.toString() ?? "-",
  //       shiftedDate,
  //       map["SHIFTED_BUILDING_NAME"]?.toString() ?? "-",
  //       map["SHIFTED_BUILDING_NUMBER"]?.toString() ?? "-",
  //       map["SHIFTED_FLOOR"]?.toString() ?? "-",
  //       map["SHIFTED_LAND_MARK"]?.toString() ?? "-",
  //       map["SHIFTED_ROOM_NUMBER"]?.toString() ?? "-",
  //       map["SHIFTED_STREET_NAME"]?.toString() ?? "-",
  //       map["SHIFTED_REGION"]?.toString() ?? "-",
  //       map["SHIFTED_ROUTE"]?.toString() ?? "-",
  //       map["DSR_BOTTLES"]?.toString() ?? "-",
  //       map["LOCATION"]?.toString() ?? "-",
  //       map["STREET_NAME"]?.toString() ?? "-",
  //       map["MAIN_ROAD"]?.toString() ?? "-",
  //       fiveGallonCount.toString(),
  //       miniDispenserCount.toString(),
  //       bottleRack.toString(),
  //       hotcoolDispenser.toString(),
  //       deliveryDate,
  //       map["CUSTOMER_STATUS"]?.toString() ?? "-",
  //         formattedNextDeliveryDate,
  //       imageBytes,
  //       map["PAYMENT_TYPE"]?.toString() ?? "-",
  //       map["REQUIRED_BOTTLES"] ?? 0,
  //       map["NEW_REGION"]?.toString() ?? "-",
  //       map["NEW_ROUTE"]?.toString() ?? "-",
  //       map["NEW_CUSTOMERCATEGORY"]?.toString() ?? "-",
  //       map["NEW_BUILDINGNAME"]?.toString() ?? "-",
  //       map["NEW_CUSTOMERNAME"]?.toString() ?? "-",
  //       selectedProductsForCC,
  //       isUrgentOrder,
  //       phoneOrderDeliveryDate,
  //       calledStatus,
  //       calledBy,
  //       calledDate,
  //       calledTime,
  //       subIssue,
  //       subDetaiIssue,
  //       mainIssue,
  //         createdAtDateTime,
  //         phoneOrderStatus,
  //         phoneOrderPaymentStatus,
  //       map["CUSTOMER_PHONE"],
  //       map["SHIFTING_LOCATION"]?.toString()??"No Location selected",
  //       map["CANCELLATION_REASON"]??"",
  //       shiftLocLat,
  //       shiftLocLong,
  //         shiftedStatus,
  //       addedByRegion,
  //       addedByRoute,
  //       addedByCustomerType,
  //       addedByCustomerName,
  //       addedByBuildingName,
  //       map["VACATION_STATUS"]?.toString()??"",
  //
  //
  //
  //     ));
  //     final data = doc.data();
  //     print("Document ID: ${doc.id}, CUSTOMER_PHONE_NUMBERS: ${data != null ? map['CUSTOMER_PHONE_NUMBERS'] ?? 'null' : 'no data'}");
  //     print("Processed document: ${map["CUSTOMER_ID"] ?? "Unknown"}");
  //   }
  //
  //   filteractivityLogsList = List.from(activityLogsList);
  //
  //   //
  //   // print(ThreeitemfilteractivityLogsList.length.toString()+"1111111111111111111111");
  //   notifyListeners();
  // }
  void processFetchedActivities(List<DocumentSnapshot> docs) {
    print(
        "Processing ${docs.length} documents for page $activityLogsCurrentPageIndex");
    activityLogsList.clear();
    filteractivityLogsList.clear();

    // Print all document IDs being fetched
    int startSerialNumber =
        (activityLogsCurrentPageIndex - 1) * activityLogsPageSize + 1;

    for (int i = 0; i < docs.length; i++) {
      var doc = docs[i];
      final data = doc.data() as Map<String, dynamic>?;

      if (data == null) {
        print("Document ${doc.id} has no data, skipping...");
        continue;
      }

      // Debug: Print all keys in the document

      // If this is the rejected document, print ALL data
      if (doc.id == '1777458991393000' || doc.id == '1777459497047000') {
        print("🔍🔍🔍 REJECTED DOCUMENT ${doc.id} FULL DATA:");
        print("🔍🔍🔍 END FULL DATA");
      }

      try {
        activityLogsList.add(ActivityModel.fromMap(data,
            sl: startSerialNumber + i, docId: doc.id));
        print("Processed document: ${data["CUSTOMER_ID"] ?? "Unknown"}");
      } catch (e) {
        print("Error processing document ${doc.id}: $e");
        continue; // Continue processing other documents
      }
    }

    filteractivityLogsList = List.from(activityLogsList);
    print("Processed ${activityLogsList.length} activities");
    notifyListeners();
  }

  clearCancelCt() {
    cancellationReasonCt.clear();
    vacationCancellationReasonCt.clear();
    customerMessageCt.clear();
    notifyListeners();
  }

  TextEditingController cancellationReasonCt = TextEditingController();
  TextEditingController vacationCancellationReasonCt = TextEditingController();
  TextEditingController customerMessageCt = TextEditingController();

  Future<void> cancelPhoneOrderByCustomerCare(
      String docID, int index, BuildContext context) async {
    HashMap<String, Object> phoneOrderMap = HashMap();

    final prefs = await SharedPreferences.getInstance();
    String agentID = prefs.getString('id') ?? 'Unknown';
    String agentName = prefs.getString('user_name') ?? 'Unknown';
    String? agentDesignation = prefs.getString('Designation');

    phoneOrderMap["CANCELLED_BY_ID"] = agentID;
    phoneOrderMap["CANCELLED_BY_NAME"] = agentName;
    phoneOrderMap["CANCELLED_BY_DESIGNATION"] = agentDesignation!;
    phoneOrderMap["PHONE_ORDER_STATUS"] = "CANCELLED";
    phoneOrderMap["CANCELLED_DATE"] = DateTime.now();
    // phoneOrderMap["CALL_TYPE"]="CANCELLED_ORDER";
    phoneOrderMap["CANCELLATION_REASON"] = cancellationReasonCt.text;
    phoneOrderMap["REASON"] = cancellationReasonCt.text;
    phoneOrderMap["CUSTOMER_MESSAGE"] = customerMessageCt.text;
    phoneOrderMap["CANCELLED_DATE"] = FieldValue.serverTimestamp();
    phoneOrderMap["CANCELLED_DATE_MILLIS"] =
        DateTime.now().microsecondsSinceEpoch;
    print(docID);
    print("docIDdocIDdocID");
    ThreeitemfilteractivityLogsList[index].phoneOrderDeliveryStatus =
        "CANCELLED";
    db
        .collection("CUSTOMER_LOGS")
        .doc(docID)
        .set(phoneOrderMap, SetOptions(merge: true));
    db
        .collection("CUSTOMER_CARE_PENDING_TASKS")
        .doc(docID)
        .set(phoneOrderMap, SetOptions(merge: true));
    db
        .collection("CUSTOMER_CARE_LOGS")
        .doc(docID)
        .set(phoneOrderMap, SetOptions(merge: true));
    db
        .collection("PHONE_ORDERS")
        .doc(docID)
        .set(phoneOrderMap, SetOptions(merge: true));
    addToCustomerOrders(
      docID,
      'cancelled',
    );
    finish(context);
    notifyListeners();
  }

  Future<void> cancelTaskByCustomerCare(
      String docID, int index, String callType, BuildContext context) async {
    // 1. Update local model object in all lists instantly
    String reason = cancellationReasonCt.text;
    String message = customerMessageCt.text;

    ActivityModel? task;
    final filteredIndex =
        ThreeitemfilteractivityLogsList.indexWhere((t) => t.id == docID);
    if (filteredIndex != -1) {
      task = ThreeitemfilteractivityLogsList[filteredIndex];
    }
    final activityIndex = activityLogsList.indexWhere((t) => t.id == docID);
    if (activityIndex != -1) {
      task ??= activityLogsList[activityIndex];
    }

    String type = callType.toUpperCase();
    if (task != null) {
      task.calledStatus = "CANCELLED";
      task.cancellationReason = reason;

      if (type == "TICKET" || type == "TICKETS RAISED") {
        task.otherCallStatus = "CANCELLED";
        task.complaintStatus = "CANCELLED";
      } else if (type == "SERVICE_REQUEST" || type == "SERVICE REQUEST") {
        task.customerStatus = "CANCELLED";
        task.otherCallStatus = "CANCELLED";
      } else if (type == "SHIFT_LOCATION" ||
          type == "SHIFT LOCATION" ||
          type == "LOCATION SHIFTED") {
        task.shiftedStatus = "CANCELLED";
        task.otherCallStatus = "CANCELLED";
      } else if (type == "PRODUCT RETURN" || type == "RETURN PRODUCT") {
        task.returnStatus = "CANCELLED";
        task.otherCallStatus = "CANCELLED";
      } else if (type == "NEW_CONNECTION" ||
          type == "NEW CONNECTION" ||
          type == "NEW CUSTOMER") {
        task.customerStatus = "CANCELLED";
        task.otherCallStatus = "CANCELLED";
      } else if (type == "OTHERCALL" ||
          type == "OTHER" ||
          type == "OTHER CALL") {
        task.otherCallStatus = "CANCELLED";
      } else if (type == "PHONEORDER" ||
          type == "PHONE ORDER" ||
          type == "PHONE ORDERS") {
        task.phoneOrderDeliveryStatus = "CANCELLED";
        task.otherCallStatus = "CANCELLED";
      }

      if (filteredIndex != -1) {
        ThreeitemfilteractivityLogsList[filteredIndex] = task;
      }
      if (activityIndex != -1) {
        activityLogsList[activityIndex] = task;
      }
    }

    // 2. Pop dialog and notify listeners immediately so UI responds instantly
    finish(context);
    notifyListeners();

    // 3. Perform async operations and background writes
    try {
      final prefs = await SharedPreferences.getInstance();
      String agentID = prefs.getString('id') ?? 'Unknown';
      String agentName = prefs.getString('user_name') ?? 'Unknown';
      String agentDesignation = prefs.getString('Designation') ?? 'Unknown';

      HashMap<String, Object> updateMap = HashMap();
      updateMap["CANCELLED_BY_ID"] = agentID;
      updateMap["CANCELLED_BY_NAME"] = agentName;
      updateMap["CANCELLED_BY_DESIGNATION"] = agentDesignation;
      updateMap["CANCELLED_DATE"] = FieldValue.serverTimestamp();
      updateMap["CANCELLED_DATE_MILLIS"] =
          DateTime.now().microsecondsSinceEpoch;
      updateMap["CANCELLATION_REASON"] = reason;
      updateMap["REASON"] = reason;
      updateMap["CUSTOMER_MESSAGE"] = message;

      // Set all status fields to CANCELLED in Firestore
      updateMap["CALLED_STATUS"] = "CANCELLED";
      updateMap["STATUS"] = "CANCELLED";
      updateMap["CALL_TYPE_STATUS"] = "CANCELLED";

      if (type == "TICKET" || type == "TICKETS RAISED") {
        updateMap["COMPLAINT_STATUS"] = "CANCELLED";
      } else if (type == "SERVICE_REQUEST" || type == "SERVICE REQUEST") {
        updateMap["REQUEST_STATUS"] = "CANCELLED";
        updateMap["CUSTOMER_STATUS"] = "CANCELLED";
      } else if (type == "SHIFT_LOCATION" ||
          type == "SHIFT LOCATION" ||
          type == "LOCATION SHIFTED") {
        updateMap["SHIFTED_STATUS"] = "CANCELLED";
      } else if (type == "PRODUCT RETURN" || type == "RETURN PRODUCT") {
        updateMap["RETURN_STATUS"] = "CANCELLED";
      } else if (type == "NEW_CONNECTION" ||
          type == "NEW CONNECTION" ||
          type == "NEW CUSTOMER") {
        updateMap["CUSTOMER_STATUS"] = "CANCELLED";
      } else if (type == "PHONEORDER" ||
          type == "PHONE ORDER" ||
          type == "PHONE ORDERS") {
        updateMap["PHONE_ORDER_STATUS"] = "CANCELLED";
      }

      WriteBatch batch = db.batch();

      List<String> universalCollections = [
        'CUSTOMER_LOGS',
        'CUSTOMER_CARE_PENDING_TASKS',
        'CUSTOMER_CARE_LOGS',
      ];

      for (String coll in universalCollections) {
        batch.set(
          db.collection(coll).doc(docID),
          updateMap,
          SetOptions(merge: true),
        );
      }

      if (type == "TICKET" || type == "TICKETS RAISED") {
        batch.set(db.collection("CUSTOMER_COMPLAINTS").doc(docID), updateMap,
            SetOptions(merge: true));
      } else if (type == "OTHERCALL" ||
          type == "OTHER" ||
          type == "OTHER CALL") {
        batch.set(db.collection("OTHERCALL").doc(docID), updateMap,
            SetOptions(merge: true));
        batch.set(db.collection("CUSTOMER_COMPLAINTS").doc(docID), updateMap,
            SetOptions(merge: true));
      } else if (type == "SERVICE_REQUEST" || type == "SERVICE REQUEST") {
        batch.set(db.collection("SERVICE_REQUEST").doc(docID), updateMap,
            SetOptions(merge: true));
      } else if (type == "PRODUCT RETURN" || type == "RETURN PRODUCT") {
        batch.set(db.collection("PRODUCT RETURN").doc(docID), updateMap,
            SetOptions(merge: true));
      } else if (type == "NEW_CONNECTION" ||
          type == "NEW CONNECTION" ||
          type == "NEW CUSTOMER") {
        batch.set(db.collection("ENQUIRIES").doc(docID), updateMap,
            SetOptions(merge: true));
        batch.set(db.collection("FOC_REQUESTS").doc(docID), updateMap,
            SetOptions(merge: true));
        batch.set(db.collection("CUSTOMERS").doc(docID), updateMap,
            SetOptions(merge: true));
      } else if (type == "SHIFT_LOCATION" ||
          type == "SHIFT LOCATION" ||
          type == "LOCATION SHIFTED") {
        batch.set(db.collection("SHIFT_LOCATION").doc(docID), updateMap,
            SetOptions(merge: true));
        batch.set(db.collection("SHIFT_LOCATION_REQUEST").doc(docID), updateMap,
            SetOptions(merge: true));
      } else if (type == "PHONEORDER" ||
          type == "PHONE ORDER" ||
          type == "PHONE ORDERS") {
        batch.set(db.collection("PHONE_ORDERS").doc(docID), updateMap,
            SetOptions(merge: true));
        addToCustomerOrders(docID, 'cancelled');
      }

      await batch.commit();

      final pendingTasksProvider =
          Provider.of<PendingTasksProvider>(context, listen: false);
      _refreshCountsInBackground(
          pendingTasksProvider, callType, task ?? ActivityModel.fromMap({}));
    } catch (error) {
      print("Error executing cancelTaskByCustomerCare in background: $error");
    }
  }

  Future<void> cancelVacationByCustomerCare(
      String docID, int index, BuildContext context, String customerId) async {
    // 1. Update local state instantly
    ThreeitemfilteractivityLogsList[index].vacationStatus = "CANCELLED";
    String reason = vacationCancellationReasonCt.text;

    // 2. Pop dialog and notify listeners immediately so UI responds instantly
    finish(context);
    notifyListeners();

    // 3. Perform async operations and background writes
    try {
      final pro =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      final prefs = await SharedPreferences.getInstance();
      String agentID = prefs.getString('id') ?? 'Unknown';
      String agentName = prefs.getString('user_name') ?? 'Unknown';
      String agentDesignation = prefs.getString('Designation') ?? 'Unknown';

      HashMap<String, Object> phoneOrderMap = HashMap();
      phoneOrderMap["CANCELLED_BY_ID"] = agentID;
      phoneOrderMap["CANCELLED_BY_NAME"] = agentName;
      phoneOrderMap["CANCELLED_BY_DESIGNATION"] = agentDesignation;
      phoneOrderMap["VACATION_STATUS"] = "CANCELLED";
      phoneOrderMap["CUSTOMER_STATUS"] = "ACTIVE";
      phoneOrderMap["CANCELLATION_REASON"] = reason;
      phoneOrderMap["REASON"] = reason;
      phoneOrderMap["CANCELLED_DATE"] = FieldValue.serverTimestamp();
      phoneOrderMap["CANCELLED_DATE_MILLIS"] =
          DateTime.now().microsecondsSinceEpoch;

      WriteBatch batch = db.batch();

      batch.set(db.collection("CUSTOMER_LOGS").doc(docID), phoneOrderMap,
          SetOptions(merge: true));
      batch.set(db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(docID),
          phoneOrderMap, SetOptions(merge: true));
      batch.delete(db.collection("CUSTOMER_CARE_LOGS").doc(docID));
      batch.set(
          db.collection("CUSTOMERS").doc(customerId),
          {
            "CUSTOMER_STATUS": "ACTIVE",
            'VACATION_STATUS': 'NO',
            'VACATION_FROM': null,
            'VACATION_TO': null,
          },
          SetOptions(merge: true));

      await batch.commit();

      if (pro.customerDetailsForExistingCustomer != null) {
        pro.customerDetailsForExistingCustomer!["CUSTOMER_STATUS"] = "ACTIVE";
        pro.customerDetailsForExistingCustomer!["VACATION_STATUS"] = "NO";
        pro.customerDetailsForExistingCustomer!["VACATION_FROM"] = null;
        pro.customerDetailsForExistingCustomer!["VACATION_TO"] = null;
        pro.notifyListeners();
      }
      notifyListeners();
    } catch (error) {
      print(
          "Error executing cancelVacationByCustomerCare in background: $error");
    }
  }

  void resetActivityLogsFilters() {
    print("======= RESETTING FILTERS =======");

    // Reset date filters
    if (selectedCustomerID.isNotEmpty) {
      fromDate = null;
      toDate = null;
    } else {
      fromDate = DateTime.now().subtract(const Duration(days: 180));
      toDate = DateTime.now();
    }
    selectedWeek = "Select Week";
    selectedMonth = "Select Month";

    // Reset region and route selections
    selectedActivityRegion.value = null;
    selectedActivityRoute.value = null;
    selectedPendingTaskRegion.value = null;
    selectedPendingTaskRoute.value = null;
    routeList.clear();

    // Clear search text
    activityLogsSearchController.clear();
    selectedActivityComplaint.value = null;

    // Reset pagination
    activityLogsLastDocument = null;
    activityLogsPages.clear();
    activityLogsCurrentPageIndex = -1;

    // Reset counters
    activityLogsDocCount = 0;

    // Clear lists
    activityLogsList.clear();
    filteractivityLogsList.clear();

    print("All activity filters have been reset");

    notifyListeners();
    print("======= RESET COMPLETE =======");
  }

  // Reschedule order in Firestore
  /// Resolves the root document ID (stripping any `_timestamp` suffix).
  String _resolveRootDocId(String logId, Map<String, dynamic> oldDocData) {
    final dynamic candidate = oldDocData['PHONE_ORDER_ID'] ??
        oldDocData['TICKET_ID'] ??
        oldDocData['SHIFT_LOCATION_ID'];
    if (candidate != null && candidate.toString().trim().isNotEmpty) {
      return candidate.toString().trim();
    }
    if (RegExp(r'_\d{10,}$').hasMatch(logId)) {
      return logId.substring(0, logId.lastIndexOf('_'));
    }
    return logId;
  }

  /// Marks the old log as Rescheduled on its original date, forks a new log
  /// with the same ORDER_NUMBER under [EFFECTIVE_DATE]/[CREATED_AT] = [parsedDate],
  /// and updates the master collection in-place on `rootId`.
  final Set<String> _reschedulingLogIds = {};

  Future<void> _executeRescheduleWithNewDoc({
    required String logId,
    required String callType,
    required String newDate,
    required String message,
    required DateTime parsedDate,
  }) async {
    if (_reschedulingLogIds.contains(logId)) {
      debugPrint("Ignoring duplicate reschedule call for $logId");
      return;
    }
    _reschedulingLogIds.add(logId);
    try {
    final prefs = await SharedPreferences.getInstance();
    final String agentID = prefs.getString('id') ?? 'Unknown';
    final String agentName = prefs.getString('user_name') ?? 'Unknown';
    final String? agentDesignation = prefs.getString('Designation');

    // 1. Read existing doc from CUSTOMER_CARE_LOGS (fallback to CUSTOMER_LOGS)
    Map<String, dynamic> oldDocData = {};
    final careSnap =
        await db.collection('CUSTOMER_CARE_LOGS').doc(logId).get();
    if (careSnap.exists && careSnap.data() != null) {
      oldDocData = Map<String, dynamic>.from(careSnap.data()!);
    } else {
      final logSnap = await db.collection('CUSTOMER_LOGS').doc(logId).get();
      if (logSnap.exists && logSnap.data() != null) {
        oldDocData = Map<String, dynamic>.from(logSnap.data()!);
      }
    }

    final String rootId = _resolveRootDocId(logId, oldDocData);
    final String newLogId =
        "${rootId}_${DateTime.now().millisecondsSinceEpoch}";
    final DateTime reschedMidday = DateTime(
        parsedDate.year, parsedDate.month, parsedDate.day, 12, 0, 0);
    final Timestamp reschedTs = Timestamp.fromDate(reschedMidday);
    final String reschedDateIso = DateFormat('yyyy-MM-dd').format(parsedDate);

    // 2. Old doc update: mark Rescheduled without overwriting EFFECTIVE_DATE / CREATED_AT
    final Map<String, dynamic> oldDocUpdate = {
      "RESCHEDULED_BY": agentID,
      "RESCHEDULED_BY_NAME": agentName,
      "RESCHEDULED_BY_DESIGNATION": agentDesignation,
      "UPDATED_AT": FieldValue.serverTimestamp(),
      "CALLED_STATUS": "Rescheduled",
      "CALL_TYPE_STATUS": "RESCHEDULED",
      "STATUS": "Rescheduled",
      "RESCHEDULED_DATE": reschedTs,
      "RESCHEDULED_DATE_STR": reschedDateIso,
      "RESCHEDULED_REMARK": message,
      "ACTIVE_LOG_ID": newLogId,
    };

    // 3. New doc data: copy old doc (keeping original DATE/TIME/CREATED_AT for "Booked:"),
    //    set EFFECTIVE_DATE to rescheduled date so it lists on that date.
    final Map<String, dynamic> newDocData = {
      ...oldDocData,
      "ID": newLogId,
      "DOC_ID": newLogId,
      "ACTIVE_LOG_ID": newLogId,
      if (oldDocData['ORDER_NUMBER'] != null)
        "ORDER_NUMBER": oldDocData['ORDER_NUMBER'],
      "RESCHEDULED_BY": agentID,
      "RESCHEDULED_BY_NAME": agentName,
      "RESCHEDULED_BY_DESIGNATION": agentDesignation,
      "UPDATED_AT": FieldValue.serverTimestamp(),
      if (oldDocData['CREATED_AT'] == null)
        "CREATED_AT": FieldValue.serverTimestamp(),
      "EFFECTIVE_DATE": reschedTs,
      "RESCHEDULED_DATE": reschedTs,
      "RESCHEDULED_DATE_STR": reschedDateIso,
      "RESCHEDULED_REMARK": message,
      "CALLED_STATUS": "Pending",
      "CALL_TYPE_STATUS": "PENDING",
      "STATUS": "PENDING",
      "ACKNOWLEDGMENT_STATUS": "PENDING",
    };
    newDocData.remove('REJECTION_REMARK');

    // 4. Master doc update (keeps Rescheduled status + new dates in-place on rootId)
    final Map<String, dynamic> masterUpdate = {
      ...oldDocUpdate,
      "DATE": reschedDateIso,
      "EFFECTIVE_DATE": reschedTs,
    };

    if (callType == "PHONEORDER") {
      oldDocUpdate["PHONE_ORDER_STATUS"] = "Rescheduled";
      oldDocUpdate["PHONE_ORDER_RESCHEDULED_DATE"] = newDate;
      oldDocUpdate["PHONE_ORDER_RESCHEDULED_DATE_TIME"] = parsedDate;

      newDocData["PHONE_ORDER_ID"] = rootId;
      newDocData["PHONE_ORDER_STATUS"] = "PENDING";
      newDocData["PHONE_ORDER_RESCHEDULED_DATE"] = newDate;
      newDocData["PHONE_ORDER_RESCHEDULED_DATE_TIME"] = parsedDate;
      newDocData["DELIVERY_DATE"] = newDate;
      newDocData["DELIVERY_DATE_MILLIES"] = parsedDate;
      newDocData["PHONE_ORDER_DELIVERY_DATE"] = parsedDate;
      newDocData["updatedAt"] = newDate;

      masterUpdate["PHONE_ORDER_STATUS"] = "Rescheduled";
      masterUpdate["PHONE_ORDER_RESCHEDULED_DATE"] = newDate;
      masterUpdate["PHONE_ORDER_RESCHEDULED_DATE_TIME"] = parsedDate;
      masterUpdate["DELIVERY_DATE"] = newDate;
      masterUpdate["DELIVERY_DATE_MILLIES"] = parsedDate;
      masterUpdate["PHONE_ORDER_DELIVERY_DATE"] = parsedDate;
      masterUpdate["updatedAt"] = newDate;
    } else if (callType == "SHIFT_LOCATION") {
      oldDocUpdate["SHIFTED_STATUS"] = "Rescheduled";
      newDocData["SHIFT_LOCATION_ID"] = rootId;
      newDocData["SHIFTED_STATUS"] = "PENDING";
      masterUpdate["SHIFTED_STATUS"] = "Rescheduled";
    } else if (callType == "PRODUCT RETURN") {
      oldDocUpdate["RETURN_STATUS"] = "Rescheduled";
      newDocData["RETURN_STATUS"] = "PENDING";
      masterUpdate["RETURN_STATUS"] = "Rescheduled";
    } else if (callType == "NEW_CONNECTION" ||
        callType == "NEW CUSTOMER" ||
        callType == "EXISTING CUSTOMER" ||
        callType == "EXISTING_CUSTOMER") {
      oldDocUpdate["CUSTOMER_STATUS"] = "Rescheduled";
      newDocData["CUSTOMER_STATUS"] = "PENDING";
      masterUpdate["CUSTOMER_STATUS"] = "Rescheduled";
    } else if (callType == "TICKET" ||
        callType == "Other" ||
        callType == "OTHERCALL" ||
        callType == "Quality") {
      oldDocUpdate["COMPLAINT_STATUS"] = "Rescheduled";
      newDocData["TICKET_ID"] = rootId;
      newDocData["COMPLAINT_STATUS"] = "PENDING";
      masterUpdate["COMPLAINT_STATUS"] = "Rescheduled";
    } else if (callType == "SERVICE_REQUEST") {
      oldDocUpdate["REQUEST_STATUS"] = "RESCHEDULED";
      oldDocUpdate["CUSTOMER_STATUS"] = "Rescheduled";
      newDocData["REQUEST_STATUS"] = "PENDING";
      newDocData["CUSTOMER_STATUS"] = "PENDING";
      newDocData["POSTPONED_TIME"] = reschedTs;
      masterUpdate["REQUEST_STATUS"] = "RESCHEDULED";
      masterUpdate["CUSTOMER_STATUS"] = "Rescheduled";
      masterUpdate["POSTPONED_TIME"] = reschedTs;
    }

    final List<Future<void>> futures = [
      // Update old doc as Rescheduled (keeps original date)
      db
          .collection('CUSTOMER_LOGS')
          .doc(logId)
          .set(oldDocUpdate, SetOptions(merge: true)),
      db
          .collection('CUSTOMER_CARE_LOGS')
          .doc(logId)
          .set(oldDocUpdate, SetOptions(merge: true)),
      // Write new doc for the rescheduled date with same ORDER_NUMBER
      db
          .collection('CUSTOMER_LOGS')
          .doc(newLogId)
          .set(newDocData, SetOptions(merge: true)),
      db
          .collection('CUSTOMER_CARE_LOGS')
          .doc(newLogId)
          .set(newDocData, SetOptions(merge: true)),
      // Replace pending task entry with newLogId
      db.collection('CUSTOMER_CARE_PENDING_TASKS').doc(logId).delete(),
      db
          .collection('CUSTOMER_CARE_PENDING_TASKS')
          .doc(newLogId)
          .set(newDocData, SetOptions(merge: true)),
    ];

    if (rootId != logId) {
      futures
          .add(db.collection('CUSTOMER_CARE_PENDING_TASKS').doc(rootId).delete());
    }

    // Update master collection in-place on rootId
    if (callType == "PHONEORDER") {
      futures.add(db
          .collection('PHONE_ORDERS')
          .doc(rootId)
          .set(masterUpdate, SetOptions(merge: true)));
      futures.add(addToCustomerOrders(rootId, 'Rescheduled'));
    } else if (callType == "SHIFT_LOCATION") {
      futures.add(db
          .collection('SHIFT_LOCATION_REQUEST')
          .doc(rootId)
          .set(masterUpdate, SetOptions(merge: true)));
    } else if (callType == "PRODUCT RETURN") {
      futures.add(db
          .collection('PRODUCT RETURN')
          .doc(rootId)
          .set(masterUpdate, SetOptions(merge: true)));
    } else if (callType == "SERVICE_REQUEST") {
      futures.add(db
          .collection('SERVICE_REQUEST')
          .doc(rootId)
          .set(masterUpdate, SetOptions(merge: true)));
    } else if (callType == "TICKET" ||
        callType == "Other" ||
        callType == "OTHERCALL" ||
        callType == "Quality") {
      futures.add(db
          .collection('CUSTOMER_COMPLAINTS')
          .doc(rootId)
          .set(masterUpdate, SetOptions(merge: true)));
      futures.add(db
          .collection('TICKETS')
          .doc(rootId)
          .set(masterUpdate, SetOptions(merge: true)));
    }

    await Future.wait(futures);
    } finally {
      _reschedulingLogIds.remove(logId);
    }
  }

  Future<void> rescheduleOrder(String logId, String newDate, String message,
      BuildContext context, int index, DateTime parsedDate) async {
    try {
      String callType = ThreeitemfilteractivityLogsList[index].callType;
      await _executeRescheduleWithNewDoc(
        logId: logId,
        callType: callType,
        newDate: newDate,
        message: message,
        parsedDate: parsedDate,
      );

      // Update local state
      ThreeitemfilteractivityLogsList[index].deliveryDate = newDate;
      ThreeitemfilteractivityLogsList[index].phoneOrderRescheduledDate =
          newDate;
      ThreeitemfilteractivityLogsList[index].remarks = message;
      ThreeitemfilteractivityLogsList[index].rescheduledReason = message;
      ThreeitemfilteractivityLogsList[index].calledStatus = "Rescheduled";
      ThreeitemfilteractivityLogsList[index].otherCallStatus = "RESCHEDULED";
      ThreeitemfilteractivityLogsList[index].phoneOrderDeliveryStatus =
          "Rescheduled";

      if (callType == "SHIFT_LOCATION") {
        ThreeitemfilteractivityLogsList[index].shiftedStatus = "Rescheduled";
      } else if (callType == "PRODUCT RETURN") {
        ThreeitemfilteractivityLogsList[index].returnStatus = "Rescheduled";
      } else if (callType == "NEW_CONNECTION" || callType == "NEW CUSTOMER") {
        ThreeitemfilteractivityLogsList[index].customerStatus = "Rescheduled";
      } else if (callType == "TICKET") {
        ThreeitemfilteractivityLogsList[index].complaintStatus = "Rescheduled";
      }

      finish(context);
      print(
          "Rescheduled log $logId of type $callType to $newDate with message $message");
    } catch (e) {
      print("Error rescheduling order: $e");
    }
    notifyListeners();
  }

  addToCustomerOrders(
    String key,
    String from,
  ) async {
    try {
      HashMap<String, Object> orderMap = HashMap();
      final now = Timestamp.fromDate(DateTime.now());
      if (from == "Rescheduled") {
        orderMap["RESCHEDULED_DATE"] = now;
        orderMap["ORDER_STATUS"] = "Rescheduled";
      } else if (from == "cancelled") {
        orderMap["CANCELLED_DATE"] = now;
        orderMap["ORDER_STATUS"] = "CANCELLED";
      }

      await db
          .collection("ORDERS")
          .doc(key)
          .set(orderMap, SetOptions(merge: true));
      notifyListeners();
    } catch (e) {
      debugPrint("failed to add to orders :$e");
      notifyListeners();
    }
  }

  Future<void> rescheduleOrderForTableRechedule(
    String logId,
    String newDate,
    String message,
    BuildContext context,
    int index,
  ) async {
    try {
      final pendingTasksProvider =
          Provider.of<PendingTasksProvider>(context, listen: false);

      String callType = pendingTasksProvider.pendingTaskList[index].callType;
      DateTime parsedDate;
      try {
        parsedDate = DateFormat('dd-MM-yyyy').parse(newDate);
      } catch (e) {
        parsedDate = DateTime.now();
      }

      await _executeRescheduleWithNewDoc(
        logId: logId,
        callType: callType,
        newDate: newDate,
        message: message,
        parsedDate: parsedDate,
      );

      // Update local state
      ThreeitemfilteractivityLogsList[index].deliveryDate = newDate;
      ThreeitemfilteractivityLogsList[index].phoneOrderRescheduledDate =
          newDate;
      ThreeitemfilteractivityLogsList[index].remarks = message;
      ThreeitemfilteractivityLogsList[index].rescheduledReason = message;
      ThreeitemfilteractivityLogsList[index].calledStatus = "Rescheduled";
      ThreeitemfilteractivityLogsList[index].otherCallStatus = "RESCHEDULED";
      ThreeitemfilteractivityLogsList[index].phoneOrderDeliveryStatus =
          "Rescheduled";

      if (callType == "SHIFT_LOCATION") {
        ThreeitemfilteractivityLogsList[index].shiftedStatus = "Rescheduled";
      } else if (callType == "PRODUCT RETURN") {
        ThreeitemfilteractivityLogsList[index].returnStatus = "Rescheduled";
      } else if (callType == "NEW_CONNECTION" || callType == "NEW CUSTOMER") {
        ThreeitemfilteractivityLogsList[index].customerStatus = "Rescheduled";
      } else if (callType == "TICKET") {
        ThreeitemfilteractivityLogsList[index].complaintStatus = "Rescheduled";
      }

      pendingTasksProvider.pendingTaskList[index].phoneOrderRescheduledDate =
          newDate;
      finish(context);
      print("Rescheduled log $logId to $newDate with message $message");
    } catch (e) {
      print("Error rescheduling order: $e");
    }
    notifyListeners();
  }

  // Cancel order in Firestore
  Future<void> cancelOrder(String logId, String reason, String message) async {
    try {
      await db
          .collection(
              'CUSTOMER_LOGS') // Adjust collection name as per your schema
          .doc(logId)
          .set({
        'CUSTOMER_STATUS': 'CANCELLED',
        'CANCELLED_REASON': reason,
        'UPDATED_AT': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      print("Cancelled log $logId with reason $reason and message $message");
    } catch (e) {
      print("Error cancelling order: $e");
    }
    notifyListeners();
  }

  Future<void> exportActivityReportToExcel(String callType) async {
    print(callType);
    // Define headers and field mappings for each call type
    Map<String, dynamic> callTypeConfigurations = {
      "PENDING": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage",
        }
      },
      "ALL": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room",
          "Date",
          "Time",
          "Complaint Category",
          "Complaint",
          "Assigned To",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room": "customerRoomNo",
          "Date": "date",
          "Time": "time",
          "Complaint Category": "issue",
          "Complaint": "complaintBrief",
          "Assigned To": "assignedTo",
          "Status": "correspondedStatus"
        }
      },
      "TICKET": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Ticket Raised Date",
          "Ticket Raised Time",
          "Complaint Category",
          "Complaint",
          "Assigned To",
          "Customer Message",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Ticket Raised Date": "date",
          "Ticket Raised Time": "time",
          "Complaint Category": "mainIssue",
          "Complaint": "complaintBrief",
          "Assigned To": "assignedTo",
          "Customer Message": "customerMessage",
          "Status": "complaintStatus"
        }
      },
      "MARK VACATION": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Date",
          "Time",
          "Vacation Start Date",
          "Vacation End Date",
          "Next Delivery Date",
          "Assigned To",
          "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Date": "date",
          "Time": "time",
          "Vacation Start Date": "vacationFromDate",
          "Vacation End Date": "vacationToDate",
          "Next Delivery Date": "customerNextDeliveryDate",
          "Assigned To": "assignedTo",
          "Customer Message": "customerMessage"
        }
      },
      "OTHERCALL": {
        "headers": ["Sl. No", "Agent Name", "Date", "Time", "Customer Message"],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage"
        }
      },
      "NEW CUSTOMER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Region",
          "Route",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "Address",
          "Building Name",
          "Floor",
          "Room No",
          "Date Of Enquiry",
          "Follow Up Date",
          "5 Gallon Water",
          "Mini dispenser",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Region": "region",
          "Route": "route",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "DSR Bottles": "dsrBottles",
          "Address": "address",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Date of Enquiry": "createdAt",
          "Follow Up Date": "followUpDate",
          "5 Gallon Water": "fiveGallon",
          "Mini dispenser": "minidispenser",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus",
        }
      },
      "NEW_CONNECTION": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Region",
          "Route",
          "Customer Type",
          "Customer Name",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "Date",
          "Time",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Region": "region",
          "Route": "route",
          "Customer Type": "customerType",
          "Customer Name": "customerName",
          "Service Day": "customerDeliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Date": "date",
          "Time": "time",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus",
        }
      },
      "EXISTING CUSTOMER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Region",
          "Route",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "5 Gallon Bottle",
          "Mini dispenser",
          "Address",
          "Building Name",
          "Floor",
          "Room No",
          "Customer Message",
          "Assigned To",
          "Date",
          "Time",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Region": "region",
          "Route": "route",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "DSR Bottles": "dsrBottles",
          "5 Gallon Bottle": "fiveGallon",
          "Mini dispenser": "minidispenser",
          "Address": "address",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Date": "date",
          "Time": "time",
          "Customer Status": "customerStatus"
        }
      },
      "SPLITACCOUNT": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Existing Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "New Customer Name",
          "Customer Message",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Existing Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "customerDeliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "New Customer Name": "newCustomerName",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus"
        }
      },
      "SHIFT_LOCATION": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Date",
          "Time",
          "Shifted Region",
          "Shifted Route",
          // "Address",
          "Location",
          "Shifted Building",
          "Shifted Floor",
          "Shifted Room",
          "Assigned To",
          "Customer Message",
          "Status",
          "Shifted Date"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Date": "date",
          "Time": "time",
          "Shifted Region": "shiftedRegion",
          "Shifted Route": "shiftedRoute",
          // "Address": "address",
          "Location": "location",
          "Shifted Building": "shiftedBuildingName",
          "Shifted Floor": "shiftedFloor",
          "Shifted Room": "shiftedRoomNo",
          "Assigned To": "assignedTo",
          "Customer Message": "customerMessage",
          "Status": "shiftedStatus",
          "Shifted Date": "shiftedCompletedDate"
        }
      },
      "PHONEORDER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Product",
          "Quantity",
          "Payment Type",
          "Reference Code",
          "Urgent Order",
          "Date Of Order",
          "Time Of Order",
          "Assigned To",
          "Accepted By",
          "Date Of Delivery",
          "Time Of Delivery",
          "Delivered By",
          "Customer Message",
          "Remarks",
          "Delivery Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Product": "product",
          "Quantity": "quantity",
          "Payment Type": "paymentType",
          "Reference Code": "referenceCode",
          "Urgent Order": "urgentOrder",
          "Date Of Order": "date",
          "Time Of Order": "time",
          "Assigned To": "assignedTo",
          "Accepted By": "acknowledgedBy",
          "Date Of Delivery": "phoneOrderDeliveryDate",
          "Time Of Delivery": "deliveryTime",
          "Delivered By": "completedBy",
          "Customer Message": "customerMessage",
          "Remarks": "remarks",
          "Delivery Status": "phoneOrderDeliveryStatus"
        }
      },
      "PRODUCT RETURN": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Product",
          "Quantity",
          "Date",
          "Time",
          "Assigned To",
          "Return Date",
          "Customer Message",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Product": "product",
          "Quantity": "quantity",
          "Date": "date",
          "Time": "time",
          "Assigned To": "assignedTo",
          "Return Date": "returnDate",
          "Customer Message": "customerMessage",
          "Status": "returnStatus"
        }
      },
      "SERVICE_REQUEST": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Complaint",
          "Complaint Brief",
          "Requested Date",
          "Requested Time",
          "Assigned To",
          "Customer Message",
          "Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Complaint": "mainIssue",
          "Complaint Brief": "complaintBrief",
          "Requested Date": "date",
          "Requested Time": "time",
          "Assigned To": "assignedTo",
          "Customer Message": "customerMessage",
          "Status": "customerStatus"
        }
      },
      "CANCELLED_ORDER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Date",
          "Time",
          "Cancellation Reason",
          "Customer Remark",
          "Cancelled By",
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Date": "date",
          "Time": "time",
          "Cancellation Reason": "cancellationReason",
          "Customer Remark": "remarks",
          "Cancelled By": "cancelledByName"
        }
      },
      "CALL_BACK": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Call Back Date",
          "Call Back Time",
          "Assigned to",
          "Customer Message",
          "Status",
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Call Back Date": "date",
          "Call Back Time": "time",
          "Assigned to": "assignedTo",
          "Customer Message": "customerMessage",
          "Status": "calledStatus"
        }
      },
    };

    // Get configuration for the specific call type
    var config = callTypeConfigurations[callType.toUpperCase()] ??
        callTypeConfigurations[callType];
    if (config == null) {
      print("Invalid call type: $callType");
      return;
    }

    List<String> headers = List<String>.from(config["headers"]);
    Map<String, String> fieldMapping =
        Map<String, String>.from(config["fieldMapping"]);

    // Create a new Excel workbook and worksheet
    final workbook = xlsio.Workbook();
    final sheet = workbook.worksheets[0];
    sheet.name = callType; // Name based on callType

    // Main Heading (Merged and Centered)
    sheet.getRangeByIndex(1, 1, 1, headers.length).merge();
    final mainHeading = sheet.getRangeByIndex(1, 1);
    mainHeading.setText('$callType Report');
    mainHeading.cellStyle.fontSize = 20;
    mainHeading.cellStyle.bold = true;
    mainHeading.cellStyle.hAlign = xlsio.HAlignType.center;

    // Header Row in Bold (Row 2)
    final headerRow = sheet.getRangeByIndex(2, 1, 2, headers.length);
    headerRow.cellStyle.bold = true;

    // Set headers dynamically
    for (int i = 0; i < headers.length; i++) {
      sheet.getRangeByIndex(2, i + 1).setText(headers[i]);
      sheet.setColumnWidthInPixels(
          i + 1, 150); // Set each column to 200 pixels wide
    }

    // Populate data rows dynamically
    for (int i = 0; i < activityLogsList.length; i++) {
      final rowData = activityLogsList[i];
      final rowIndex = i + 3;

      for (int j = 0; j < headers.length; j++) {
        String headerName = headers[j];
        String modelField = fieldMapping[headerName] ?? "";

        // Use reflection to get the value dynamically
        dynamic value = _getValueByFieldName(rowData, modelField);

        if (value is num) {
          sheet.getRangeByIndex(rowIndex, j + 1).setNumber(value.toDouble());
        } else {
          sheet
              .getRangeByIndex(rowIndex, j + 1)
              .setText(value?.toString() ?? "");
        }
      }
    }

    // Save and download the Excel file
    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();
    //
    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', '${callType}_Report.xlsx')
      ..click();
    html.Url.revokeObjectUrl(url);
  }

  dynamic _getValueByFieldName(ActivityModel model, String fieldName) {
    switch (fieldName) {
      case 'correspondedStatus':
        return model.correspondedStatus;
      case 'product':
        if (model.callType == 'PHONEORDER') {
          List<String> productNames = [];

          // Same logic as table
          for (var product in accessoriesListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              productNames.add(product.productName ?? '');
            }
          }
          for (var product in petBottlesListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              productNames.add(product.productName ?? '');
            }
          }
          for (var product in fiveGallonListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              productNames.add(product.productName ?? '');
            }
          }

          // 🔵 ADD COUPONS: Check productModel directly for coupons
          for (var product in model.productModel) {
            // Check if it's a coupon (category is "coupons" or "coupon" or has couponId)
            String? category = product.productCategory?.toLowerCase();
            bool isCoupon = (category == 'coupons' || category == 'coupon') ||
                (product.couponId != null && product.couponId!.isNotEmpty);

            if (isCoupon && product.quantity != null && product.quantity! > 0) {
              // Only add if not already in the list
              if (!productNames.contains(product.productName)) {
                productNames.add(product.productName);
                print(
                    "🟢 Added coupon to table: ${product.productName} (Qty: ${product.quantity}, Category: ${product.productCategory})");
              }
            }
          }

          print("🟡 Total products in table: ${productNames.length}");
          print("🟡 Product names: ${productNames.join(', ')}");
          return productNames.join('\n');
        }

        if (model.callType == 'PRODUCT RETURN') {
          List<String> productNames = [];

          final productReturnData = model.productReturnData;
          if (productReturnData != null) {
            // 5 Gallon Bottle
            final fiveGallonReturn =
                productReturnData['fiveGallonBottle']?['return'];
            if (fiveGallonReturn != null && fiveGallonReturn > 0) {
              productNames.add('5 Gallon Bottle');
            }

            // Other products
            final productsMap =
                productReturnData['products'] as Map<String, dynamic>? ?? {};
            productsMap.forEach((productName, productData) {
              final quantity = productData['return'];
              if (quantity != null && quantity > 0) {
                productNames.add(productName);
              }
            });
          }

          return productNames.isNotEmpty
              ? productNames.join('\n')
              : 'No Products';
        }
        return '';

      case 'quantity':
        if (model.callType == 'PHONEORDER') {
          List<String> quantities = [];

          // Same logic as table
          for (var product in accessoriesListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              quantities.add(matchedProduct.quantity.toString());
            }
          }
          for (var product in petBottlesListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              quantities.add(matchedProduct.quantity.toString());
            }
          }
          for (var product in fiveGallonListNew) {
            var matchedProduct = model.productModel.firstWhere(
              (p) => p.productName == product.productName,
              orElse: () => SelectedProduct(
                  productID: '',
                  productName: '',
                  productCategory: '',
                  price: '',
                  quantity: 0),
            );
            if (matchedProduct.quantity != null &&
                matchedProduct.quantity > 0) {
              quantities.add(matchedProduct.quantity.toString());
            }
          }

          // 🔵 ADD COUPON QUANTITIES: Check productModel directly for coupons
          for (var product in model.productModel) {
            // Check if it's a coupon (category is "coupons" or "coupon" or has couponId)
            String? category = product.productCategory?.toLowerCase();
            bool isCoupon = (category == 'coupons' || category == 'coupon') ||
                (product.couponId != null && product.couponId!.isNotEmpty);

            if (isCoupon && product.quantity != null && product.quantity! > 0) {
              // Find the index in productNames to match the quantity
              // We'll add quantities in the same order as products
              quantities.add(product.quantity.toString());
              print(
                  "🟢 Added coupon quantity to table: ${product.productName} (Qty: ${product.quantity}, Category: ${product.productCategory})");
            }
          }

          print("🟡 Total quantities in table: ${quantities.length}");
          return quantities.join('\n');
        }

        if (model.callType == 'PRODUCT RETURN') {
          List<String> quantities = [];

          final productReturnData = model.productReturnData;
          if (productReturnData != null) {
            // 5 Gallon Bottle
            final fiveGallonReturn =
                productReturnData['fiveGallonBottle']?['return'];
            if (fiveGallonReturn != null && fiveGallonReturn > 0) {
              quantities.add(fiveGallonReturn.toString());
            }

            // Other products
            final productsMap =
                productReturnData['products'] as Map<String, dynamic>? ?? {};
            productsMap.forEach((productName, productData) {
              final quantity = productData['return'];
              if (quantity != null && quantity > 0) {
                quantities.add(quantity.toString());
              }
            });
          }

          return quantities.isNotEmpty ? quantities.join('\n') : '—';
        }
        return '';

      case 'returnDate':
        final value = model.productReturnData?['returnDate'];
        if (value == null) return "-";

        if (value is Timestamp) {
          return DateFormat('dd-MM-yyyy').format(value.toDate());
        } else if (value is String) {
          try {
            return DateFormat('dd-MM-yyyy').format(DateTime.parse(value));
          } catch (e) {
            return "-";
          }
        } else {
          return "-";
        }

      case 'sl':
        return model.sl;
      case 'id':
        return model.id;
      case 'callType':
        return model.callType;
      case 'complaintBrief':
        return model.complaintBrief;
      case 'createdAt':
        return model.createdAt;
      case 'customerId':
        return model.customerId;
      case 'customerMessage':
        return model.customerMessage;
      case 'customerName':
        return model.customerName;
      case 'customerPhoneNumber':
        return model.customerPhoneNumber;
      case 'region':
        return model.customerRegion;
      case 'route':
        return model.customerRoute;
      case 'date':
        return model.date;
      case 'forwardedById':
        return model.forwardedById;
      case 'agentName':
        return model.agentName;
      case 'issue':
        return model.issue;
      case 'mainIssue':
        return model.mainIssue;
      case 'role':
        return model.role;
      case 'time':
        return model.time;
      case 'customerBuildingName':
        return model.customerBuildingName;
      case 'customerCategory':
        return model.customerCategory;
      case 'customerDeliveryDay':
        return model.customerDeliveryDay;
      case 'customerFloorNo':
        return model.customerFloorNo;
      case 'customerRoomNo':
        return model.customerRoomNo;
      case 'customerType':
        return model.customerCategory;
      case 'vacationFromDate':
        return model.vacationFromDate;
      case 'vacationToDate':
        return model.vacationToDate;
      case 'customerNextDeliveryDate':
        return model.customerNextDeliveryDate;
      case 'assignedTo':
        return model.assignedTo;
      case 'deliveryDay':
        return model.deliveryDay;
      case 'phoneOrderDeliveryDate':
        return model.deliveryDate;
      case 'dsrShift':
        return model.dsrShift;
      case 'dsrBottles':
        return model.dsrBottles;
      case 'address':
        return "${model.shiftedStreet}, ${model.shiftedLandmark}";
      // case 'followUpDate': return model.followUpDate;
      // case 'fiveGallonBottle': return model.fiveGallonBottle;
      // case 'minidispenser': return model.minidispenser;
      case 'customerStatus':
        return model.customerStatus;
      // case 'newCustomerName': return model.newCustomerName;
      case 'shiftedRegion':
        return model.shiftedRegion;
      case 'shiftedRoute':
        return model.shiftedRoute;
      case 'shiftedBuildingName':
        return model.shiftedBuildingName;
      case 'shiftedFloor':
        return model.shiftedFloor;
      case 'shiftedRoomNo':
        return model.shiftedRoomNo;
      case 'returnStatus':
        return model.returnStatus;
      case 'complaintStatus':
        return model.complaintStatus;
      case 'shiftedStatus':
        return model.shiftedStatus;
      case 'shiftedCompletedDate':
        bool isCompleted =
            model.shiftedStatus.trim().toLowerCase() == 'completed' ||
                model.otherCallStatus.trim().toLowerCase() == 'completed';
        return isCompleted ? model.statusActionDateTime : '-';
      case 'paymentType':
        return model.paymentType;
      case 'urgentOrder':
        return model.urgentOrder;
      case 'phoneOrderDeliveryStatus':
        return model.phoneOrderDeliveryStatus;
      case 'deliveryTime':
        return model.deliveryTime;
      case 'remarks':
        return model.remarks;
      case 'acknowledgedBy':
        return model.acknowledgedBy;
      case 'completedBy':
        return model.completedBy;
      case 'cancellationReason':
        return model.cancellationReason;
      case 'cancelledByName':
        return model.cancelledByName;
      case 'calledStatus':
        return model.calledStatus.toLowerCase();
      // case "returnDate": return model.productReturnData?['returnDate'];
      case 'location':
        return convertToDMS(model.shiftedLocLat, model.shiftedLocLong);
      default:
        return "";
    }
  }

  String convertToDMS(double lat, double lon) {
    String latitude = _convert(lat, isLat: true);
    String longitude = _convert(lon, isLat: false);
    return "$latitude $longitude";
  }

  String _convert(double decimalDegree, {required bool isLat}) {
    final direction = isLat
        ? (decimalDegree >= 0 ? 'N' : 'S')
        : (decimalDegree >= 0 ? 'E' : 'W');

    double absValue = decimalDegree.abs();

    int degrees = absValue.floor();
    double minutesFull = (absValue - degrees) * 60;
    int minutes = minutesFull.floor();
    double seconds = (minutesFull - minutes) * 60;

    // Format with 1 decimal place for seconds
    return "$degrees°${minutes.toString().padLeft(2, '0')}'${seconds.toStringAsFixed(1).padLeft(4, '0')}$direction";
  }
  // dynamic _getValueByFieldNameOld(ActivityModel model, String fieldName) {
  //   switch (fieldName) {
  //     case 'sl': return model.sl;
  //     case 'id': return model.id;
  //     case 'callType': return model.callType;
  //     case 'complaintBrief': return model.complaintBrief;
  //     case 'createdAt': return model.createdAt;
  //     case 'customerId': return model.customerId;
  //     case 'customerMessage': return model.customerMessage;
  //     case 'customerName': return model.customerName;
  //     case 'customerPhoneNumber': return model.customerPhoneNumber;
  //     case 'region': return model.customerRegion;
  //     case 'route': return model.customerRoute;
  //     case 'date': return model.date;
  //     case 'forwardedById': return model.forwardedById;
  //     case 'agentName': return model.agentName;
  //     case 'issue': return model.issue;
  //     case 'role': return model.role;
  //     case 'time': return model.time;
  //     case 'customerBuildingName': return model.customerBuildingName;
  //     case 'customerCategory': return model.customerCategory;
  //     case 'customerDeliveryDay': return model.customerDeliveryDay;
  //     case 'customerFloorNo': return model.customerFloorNo;
  //     case 'customerRoomNo': return model.customerRoomNo;
  //     case 'vacationFromDate': return model.vacationFromDate;
  //     case 'vacationToDate': return model.vacationToDate;
  //     case 'assignedTo': return model.assignedTo;
  //     case 'deliveryDay': return model.deliveryDay;
  //     case 'dsrShift': return model.dsrShift;
  //     case 'dsrBottles': return model.dsrBottles;
  //   // case 'address': return model.address;
  //   // case 'followUpDate': return model.followUpDate;
  //   // case 'fiveGallonBottle': return model.fiveGallonBottle;
  //   // case 'minidispenser': return model.minidispenser;
  //   case 'customerStatus': return model.customerStatus;
  //   // case 'newCustomerName': return model.newCustomerName;
  //     case 'shiftedRegion': return model.shiftedRegion;
  //     case 'shiftedRoute': return model.shiftedRoute;
  //     case 'shiftedbuilding': return model.shiftedBuildingName;
  //     case 'shiftedfloor': return model.shiftedFloor;
  //     case 'shiftedfloor': return model.shiftedRoomNo;
  //     case 'returnStatus': return model.returnStatus;
  //     case "returnDate": return model.productReturnData?['returnDate'];
  //   // case 'location': return model.location;
  //     default: return "";
  //   }
  // }

  ValueNotifier<String?> selectedPendingTaskRegion =
      ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedPendingTaskRoute =
      ValueNotifier<String?>(null);

  List<RegionModel> regionModelList = [];
  Future<void> getRegionsForAdmin() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRegionsForAdmin',
    );  
    try {
      var value = await db
          .collection("REGIONS")
          .orderBy("ADDED_DATE", descending: true)
          .get();

      session.trackRead('REGIONS', 'get', value.docs.length);
      if (value.docs.isNotEmpty) {
        regionModelList.clear();
        for (var element in value.docs) {
          Map<String, dynamic> reg = element.data();
          regionModelList.add(RegionModel(
              element.id, reg["REGION_NAME"].toString() ?? "", false));
        }
      }
    } catch (e) {
      print("Error in getRegionsForAdmin: $e");
    } finally {
      session.end();
    }
  }

  void resetAndFetchActivityLogProvider(String callType) {
    isActivityLogsFilterActive = false;

    resetActivityLogsFilters();
    applyInitalActivityLogs(callType);
    // applyInitalActivityLogsAll();
  }

  /// activitiesLoges web tab call type list

  int selectedTabIndex = 0;
  final List<Map<String, dynamic>> tabOptions = [
    {
      'label': 'All',
      'Image': 'assets/web/icons/otherIconBlkColor.png',
      'tab': 'ALL',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("ALL");
      },
    },
    {
      'label': 'Call Back',
      'Image': 'assets/web/icons/otherIconBlkColor.png',
      'tab': 'CALL_BACK',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("CALL_BACK");
      }, // Replace with actual function
    },
    {
      'label': 'Tickets Raised',
      'Image': 'assets/web/icons/ticketRaiseBlackColor.png',
      'tab': 'TICKET',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("TICKET");
      }, // Replace with actual function
    },
    {
      'label': 'Phone Orders',
      'Image': 'assets/web/icons/phoneoRDERbLACKcOLOR.png',
      'tab': 'PHONEORDER',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("PHONEORDER");
      },
    },
    {
      'label': 'Location Shifted',
      'Image': 'assets/web/icons/locationShiftedBlbColor.jpg',
      'tab': 'SHIFT_LOCATION',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("SHIFT_LOCATION");
      },
    },
    {
      'label': 'On vacation',
      'Image': 'assets/web/icons/onVactionBlkColor.jpg',
      'tab': 'MARK VACATION',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("MARK VACATION");
      },
    },
    {
      'label': 'Return Product',
      'Image': 'assets/icons/return_product_img.png',
      'tab': 'PRODUCT RETURN',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("PRODUCT RETURN");
      },
    },
    {
      'label': 'Other',
      'Image': 'assets/web/icons/otherIconBlkColor.png',
      'tab': 'OTHERCALL',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("OTHERCALL");
      },
    },
    {
      'label': 'New Connection',
      'Image': 'assets/icons/newCustomerBlkColor.png',
      'tab': 'NEW_CONNECTION',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("NEW_CONNECTION");
      },
    },
    {
      'label': 'Service Request',
      'Image': 'assets/web/icons/serviceBlKcOLORIcons.jpg',
      'tab': 'SERVICE_REQUEST',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("SERVICE_REQUEST");
      },
    },
    {
      'label': 'Cancelled Orders',
      'Image': 'assets/icons/orderCancel.png', // Or another appropriate icon
      'tab': 'CANCELLED_ORDER',
      'action': (ActivityLogsProvider carePro) {
        carePro.fetchActivityRegions();
        carePro.applyInitalActivityLogs("CANCELLED_ORDER");
      },
    },
  ];

  // void resetFilterActivityLogsFilters() {
  //   isActivityLogsFilterActive = false;
  //   DateTime day = DateTime.now();
  //   DateTime firstDate = day.subtract(const Duration(days: 180));
  //   // DateTime firstDate =
  //   //     DateTime(day.year, day.month, day.day);
  //   toDate = firstDate;
  //   fromDate = day;
  //   notifyListeners();
  // }

  void resetFilterActivityLogsFilters() {
    resetActivityLogsFilters();
  }

  setSecondFilter(int index) {
    selectedTabIndex = index;
    selectedWeek = 'Select Week';
    selectedMonth = 'Select Month';

    notifyListeners();
  }

  List<NewProduct> couponsListNew = [];
  List<NewProduct> accessoriesListNew = [];
  List<NewProduct> petBottlesListNew = [];
  List<NewProduct> fiveGallonListNew = [];
  bool isLoadingProducts = false;
  List<SelectedProduct> selectedProductsForCC = [];

  void clearAllProductsCache() {
    couponsListNew.clear();
    accessoriesListNew.clear();
    petBottlesListNew.clear();
    fiveGallonListNew.clear();
    selectedProductsForCC.clear();
    debugPrint("🧹 [CACHE CLEARED] All products cache invalidated in ActivityLogsProvider");
  }

  Future<void> getAllProducts(String? religion, {bool forceRefresh = false}) async {
    if (!forceRefresh &&
        (couponsListNew.isNotEmpty ||
            accessoriesListNew.isNotEmpty ||
            petBottlesListNew.isNotEmpty ||
            fiveGallonListNew.isNotEmpty)) {
      debugPrint("⚡ [CACHE HIT] Returning cached products in ActivityLogsProvider");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllProducts',
    );  
    isLoadingProducts = true;
    notifyListeners();

    try {
      QuerySnapshot snapshot = await db.collection('PRODUCTS').get();
       session.trackRead('PRODUCTS', 'get', snapshot.docs.length);
      couponsListNew.clear();
      accessoriesListNew.clear();
      petBottlesListNew.clear();
      fiveGallonListNew.clear();
      selectedProductsForCC.clear(); // Clear to avoid duplicates

      for (var doc in snapshot.docs) {
        NewProduct product = NewProduct.fromFirestore(
            doc.data() as Map<String, dynamic>, doc.id);
        switch (product.productCategoryName.toLowerCase()) {
          case 'coupons':
            couponsListNew.add(product);
            break;
          case 'accessories':
            accessoriesListNew.add(product);
            break;
          case 'pet bottles':
            petBottlesListNew.add(product);
            break;
          case 'five gallon bottle':
            fiveGallonListNew.add(product);
            print(product.productName + "nameeeeeee");
            // Assuming we need to pick a price from productPrices
            // For example, using a default region key or first available price
            String price = '0';
            if (product.productPrices.isNotEmpty) {
              // Example: Use first available price or specify a region key
              // Replace 'default' with actual region key or logic to select region
              ProductPrice? selectedPrice = product.productPrices[religion] ??
                  product.productPrices.values.first;
              price = selectedPrice.price.toString();
            }
            selectedProductsForCC.add(SelectedProduct(
              productID: doc.id,
              productName: product.productName,
              productCategory: product.productCategoryName,
              price: price,
              quantity: 1.0, // Default quantity
            ));
            break;
        }
      }
    } catch (e) {
      print('Error fetching products: $e');
    } finally {
      isLoadingProducts = false;
      notifyListeners();
      session.end();
    }
  }

  bool isLastThreeLogsLoading = false;

  void addActivityLogOptimistically(Map<String, dynamic> logData, String docId) {
    try {
      final callType =
          (logData['CALL_TYPE'] ?? '').toString().trim().toUpperCase();
      if (callType == "CANCELLED_ORDER" ||
          callType == "CANCELLED ORDER" ||
          callType == "CANCELLED DSR" ||
          callType == "CANCELLED_DSR" ||
          callType == "CANCEL_DSR") {
        return;
      }
      final newLog = ActivityModel.fromMap(logData, docId: docId);
      // Remove any existing log with the same ID if editing
      ThreeitemfilteractivityLogsList.removeWhere((item) => item.id == docId);
      // Insert new log at the top
      ThreeitemfilteractivityLogsList.insert(0, newLog);
      // Keep only top 3 items
      if (ThreeitemfilteractivityLogsList.length > 3) {
        ThreeitemfilteractivityLogsList =
            ThreeitemfilteractivityLogsList.sublist(0, 3);
      }
      notifyListeners();
    } catch (e) {
      print('Error adding activity log optimistically: $e');
    }
  }

  Future<void> fetchLastThreeActivityLogs(String userID) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchLastThreeActivityLogs',
    );
    if (ThreeitemfilteractivityLogsList.isEmpty) {
      isLastThreeLogsLoading = true;
      notifyListeners();
    }
    print("fetch staRTT");
    print(userID);
    try {
      // Query the CUSTOMER_LOGS collection
      final querySnapshot = await FirebaseFirestore.instance
          .collection('CUSTOMER_LOGS')
          .where('CUSTOMER_ID', isEqualTo: userID)
          .orderBy('CREATED_AT', descending: true)
          .limit(10)
          .get();
      session.trackRead('CUSTOMER_LOGS', 'get', querySnapshot.docs.length);

      print(
          "📦 Fetched ${querySnapshot.docs.length} documents for customer $userID");

      // Convert documents to ActivityModel objects and update the list (filtering out cancelled DSR)
      ThreeitemfilteractivityLogsList = querySnapshot.docs
          .map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            print("📦 Document ${doc.id}:");
            print("  ACKNOWLEDGMENT_STATUS: ${data['ACKNOWLEDGMENT_STATUS']}");
            print("  REJECTION_REMARK: ${data['REJECTION_REMARK']}");
            return ActivityModel.fromMap(data, docId: doc.id);
          })
          .where((log) {
            final type = log.callType.trim().toUpperCase();
            return type != "CANCELLED_ORDER" &&
                type != "CANCELLED ORDER" &&
                type != "CANCELLED DSR" &&
                type != "CANCELLED_DSR" &&
                type != "CANCEL_DSR";
          })
          .take(3)
          .toList();

      notifyListeners();
    } catch (e) {
      print('Error fetching last three activity logs: $e');
    } finally {
      isLastThreeLogsLoading = false;
      notifyListeners();
      session.end();
    }
    print("fetch ENDED ${ThreeitemfilteractivityLogsList.length}");
  }

  String agentName = "";
  void getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    agentName = prefs.getString('user_name') ?? 'Guest';
    notifyListeners();
  }
}
