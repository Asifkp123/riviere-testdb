import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Salesman/controllers/customerDetailScreenController.dart';
import '../Widgets/serviceRequestForCustomerCare.dart';
import '../Widgets/showDialogs/ShiftCustomer_showDialogue.dart';
import '../Widgets/showDialogs/raise_a_ticket.dart';
import '../Widgets/showDialogs/returnProduct_showDialog.dart';
import '../Widgets/otherCallForCustomerCare.dart';
import '../modalClass/activityModel.dart';
import '../views/PendingTasksForCustomerCare/editPendingTasks.dart';
import '../views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import 'CustomerCareWebMainProvider.dart';

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/myColors.dart' as myColors;
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'activityLogsProvider.dart';

class PendingTaskProviderNew extends ChangeNotifier {

  PendingTaskProviderNew(){
    print("its working here3eeeee");
  }

  String _selectedCategory = 'All';
  int _currentPage = 1;
  int _totalPages = 10;
  String _searchQuery = '';
  bool _isCollapsed = false;
  final TextEditingController remarkController = TextEditingController();

  String get selectedCategory => _selectedCategory;
  int get currentPage => _currentPage;
  int get totalPages => _totalPages;
  String get searchQuery => _searchQuery;
  bool get isCollapsed => _isCollapsed;

  int selectedTaskIndex = 0;

  ValueNotifier<String> thisPage = ValueNotifier("listing");

  // Tab options with fetch actions
  final List<Map<String, dynamic>> tabOptions = [
    {
      'label': 'Tickets Raised',
      'Image': 'assets/web/icons/ticketRaiseBlackColor.png',
      'tab': 'TICKET',
      'action': (CustomerCareWebMainProvider carePro,
          PendingTasksProvider pendingPro, BuildContext context) async {
        carePro.fetchActivityRegions();
        carePro.fetchTicketCounts();
        await Future.wait([
          pendingPro.fetchInitalPendingTasks("TICKET", context),
          pendingPro.fetchAllPendingTaskTicketRaisedCount(),
        ]);
      },
    },
    {
      'label': 'Phone Orders',
      'Image': 'assets/web/icons/phoneoRDERbLACKcOLOR.png',
      'tab': 'PHONEORDER',
      'action': (CustomerCareWebMainProvider carePro,
          PendingTasksProvider pendingPro, BuildContext context) async {
        // carePro.fetchActivityRegions();
        await Future.wait([
          pendingPro.fetchInitalPendingTasks("PHONEORDER", context),
          pendingPro.fetchAllPendingTaskPhoneOrderCount(),
        ]);
      },
    },
    {
      'label': 'Location Shifted',
      'Image': 'assets/web/icons/locationShiftedBlbColor.jpg',
      'tab': 'SHIFT_LOCATION',
      'action': (CustomerCareWebMainProvider carePro,
          PendingTasksProvider pendingPro, BuildContext context) async {
        carePro.fetchActivityRegions();
        await Future.wait([
          pendingPro.fetchInitalPendingTasks("SHIFT_LOCATION", context),
          pendingPro.fetchAllPendingTaskLocationShiftedCount(),
        ]);
      },
    },
    {
      'label': 'Other',
      'Image': 'assets/web/icons/otherIconBlkColor.png',
      'tab': 'OTHERCALL',
      'action': (CustomerCareWebMainProvider carePro,
          PendingTasksProvider pendingPro, BuildContext context) async {
        carePro.fetchActivityRegions();
        await Future.wait([
          pendingPro.fetchInitalPendingTasks("OTHERCALL", context),
          pendingPro.fetchAllPendingOtherCallCount(),
        ]);
      },
    },
    {
      'label': 'New Customer',
      'Image': 'assets/web/icons/newCusBlkColor.jpg',
      'tab': 'NEW CUSTOMER',
      'action': (CustomerCareWebMainProvider carePro,
          PendingTasksProvider pendingPro, BuildContext context) async {
        carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesNewCustomerCount();
        await Future.wait([
          pendingPro.fetchInitalPendingTasks("NEW CUSTOMER", context),
          pendingPro.fetchAllPendingTaskNewCustomerCount(),
        ]);
      },
    },
    {
      'label': 'Existing Customer',
      'Image': 'assets/icons/newCustomerBlkColor.png',
      'tab': 'EXISTING CUSTOMER',
      'action': (CustomerCareWebMainProvider carePro,
          PendingTasksProvider pendingPro, BuildContext context) async {
        carePro.fetchActivityRegions();
        await Future.wait([
          pendingPro.fetchInitalPendingTasks("EXISTING CUSTOMER", context),
          pendingPro.fetchAllPendingTaskExistingCustomerCount(),
        ]);
      },
    },
    {
      'label': 'Return Product',
      'Image': 'assets/web/icons/newCusBlkColor.jpg',
      'tab': 'PRODUCT RETURN',
      'action': (CustomerCareWebMainProvider carePro,
          PendingTasksProvider pendingPro, BuildContext context) async {
        carePro.fetchActivityRegions();
        await Future.wait([
          pendingPro.fetchInitalPendingTasks("PRODUCT RETURN", context),
          pendingPro.fetchAllPendingReturnProductCount(),
        ]);
      },
    },
    {
      'label': 'Service Request',
      'Image': 'assets/web/icons/serviceBlKcOLORIcons.jpg',
      'tab': 'SERVICE_REQUEST',
      'action': (CustomerCareWebMainProvider carePro,
          PendingTasksProvider pendingPro, BuildContext context) async {
        carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesServiceRequestCount();
        await Future.wait([
          pendingPro.fetchInitalPendingTasks("SERVICE_REQUEST", context),
          pendingPro.fetchAllPendingServiceRequestCount(),
        ]);
      },
    },
    {
      'label': 'New Connection',
      'Image': 'assets/icons/newCustomerBlkColor.png',
      'tab': 'NEW_CONNECTION',
      'action': (CustomerCareWebMainProvider carePro,
          PendingTasksProvider pendingPro, BuildContext context) async {
        carePro.fetchActivityRegions();
        await Future.wait([
          pendingPro.fetchInitalPendingTasks("NEW_CONNECTION", context),
          pendingPro.fetchAllPendingNewConnectionCount(),
        ]);
      },
    },
  ];

  changeThisPageValue(String page) {
    thisPage.value = page.toLowerCase();
    if (page == 'description') {
      _isCollapsed = true;
    }
    // Remove notifyListeners() since we're using ValueNotifier
    // The ValueNotifier will automatically notify its listeners
  }

  Future<void> selectCategory(String category, BuildContext context) async {
    final pendingTaskPro =
        Provider.of<PendingTasksProvider>(context, listen: false);
    thisPage.value = 'listing';
    _selectedCategory = category;
    _currentPage = 1;
    notifyListeners();
    // Execute fetch action for the selected category

    pendingTaskPro.resetAndFetchPendingTaskProvider(_selectedCategory, context);
    pendingTaskPro.fetchStatusCountsForCategory(_selectedCategory);
    // executeFetchAction(category, context);
    // Only notify listeners for ChangeNotifier properties, not ValueNotifier
  }

  void setCurrentPage(int page) {
    _currentPage = page;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleCollapse() {
    _isCollapsed = !_isCollapsed;
    notifyListeners();
  }

  void selectTask(int index) {
    // Validate index before setting
    if (index >= 0) {
      selectedTaskIndex = index;
      notifyListeners();
    }
  }

  // Helper method to safely get string values with fallbacks
  String getSafeString(String? value, String fallback) {
    return (value?.isNotEmpty == true) ? value! : fallback;
  }

  // Method to execute fetch actions for a specific category
  Future<void> executeFetchAction(String category, BuildContext context) async {
    try {
      print('executeFetchAction: "$category"');

      final carePro =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);
      final pendingPro =
          Provider.of<PendingTasksProvider>(context, listen: false);

      final normalizedCategory = category.trim();

      /// ✅ STEP 1: CONFIG MAP (single source of truth)
      final Map<String, Map<String, dynamic>> config = {
        'All': {
          'type': 'ALL',
          'count': () => pendingPro.fetchAllStatusCounts(),
        },
        'Call Back': {
          'type': 'CALL_BACK',
          'count': () => pendingPro.fetchAllPendingCallBackCount(),
        },
        'Cancelled Orders': {
          'type': 'Cancelled',
          'count': () => pendingPro.fetchCancelledOrdersStatusCounts(),
        },
        'Rescheduled Orders': {
          'type': 'Rescheduled',
          'count': () => pendingPro.fetchRescheduledOrdersStatusCounts(),
        },
      };

      /// ✅ STEP 2: HANDLE STATIC CATEGORIES
      if (config.containsKey(normalizedCategory)) {
        final item = config[normalizedCategory]!;

        pendingPro.selectedCallTypeNotifier.value = item['type'];
        print('CallType set: ${item['type']}');

        /// 🔥 Fetch MAIN data FIRST (fast UI)
        await pendingPro.fetchInitalPendingTasks(item['type'], context);

        /// 🔥 Fetch COUNTS AFTER (non-blocking)
        Future.microtask(() async {
          try {
            await item['count']();
          } catch (e) {
            print("Count fetch error: $e");
          }
        });

        return;
      }

      /// ✅ STEP 3: SPECIAL CASE
      if (normalizedCategory == 'Assigned to Call Centre') {
        print('Handled by sub-menu');
        return;
      }

      /// ✅ STEP 4: DYNAMIC TAB HANDLING
      final tabOption = tabOptions.firstWhere(
        (option) => option['label'] == normalizedCategory,
        orElse: () => {},
      );

      if (tabOption.isEmpty || tabOption['action'] == null) {
        print('No action for: $category');
        return;
      }

      final tab = tabOption['tab'] as String;
      pendingPro.selectedCallTypeNotifier.value = tab;

      /// 🔥 MAIN FETCH FIRST
      await pendingPro.fetchInitalPendingTasks(tab, context);

      /// 🔥 CUSTOM ACTION (if any)
      final action = tabOption['action'] as Function;
      Future.microtask(() async {
        try {
          await action(carePro, pendingPro, context);
        } catch (e) {
          print("Action error: $e");
        }
      });

      print('Executed category: $category');
    } catch (e, stackTrace) {
      print('Error executing fetch action: $e');
      print('Stack: $stackTrace');

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading $category tasks'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // Method to get icon asset path for call types
  String getIconForCallType(String callType, ActivityModel item) {
    switch (callType.toUpperCase()) {
      case 'TICKET':
        return 'assets/web/icons/ticketRaiseBlackColor.png';
      case 'PHONEORDER':
        return item.phoneOrderDeliveryStatus == "Rescheduled"
            ? "assets/web/icons/reschedule.png"
            : item.phoneOrderDeliveryStatus == "CANCELLED"
                ? 'assets/web/cancelled_icon.png'
                : 'assets/web/icons/phoneoRDERbLACKcOLOR.png';
      case 'SHIFT_LOCATION':
        return 'assets/web/icons/locationShiftedBlbColor.jpg';
      case 'OTHERCALL':
        return 'assets/web/icons/otherIconBlkColor.png';
      case 'NEW CUSTOMER':
        return 'assets/web/icons/newCusBlkColor.jpg';
      case 'EXISTING CUSTOMER':
        return 'assets/icons/newCustomerBlkColor.png';
      case 'PRODUCT RETURN':
        return 'assets/icons/return_product_img.png';
      case 'SERVICE_REQUEST':
        return 'assets/web/icons/serviceBlKcOLORIcons.jpg';
      case 'NEW_CONNECTION':
        return 'assets/icons/newCustomerBlkColor.png';
      case 'CALL_BACK':
        return 'assets/icons/call.png';
      case 'CANCELLED':
        return 'assets/icons/canceldsricon.png';
      case 'RESCHEDULED':
        return 'assets/web/icons/reschedule.png';
      default:
        return 'assets/web/icons/otherIconBlkColor.png';
    }
  }

  // Method to get color for call types
  Color getColorForCallType(String callType, ActivityModel item) {
    switch (callType.toUpperCase()) {
      case 'TICKET':
        return Colors.orange[600]!;
      case 'PHONEORDER':
        return item.phoneOrderDeliveryStatus == "CANCELLED"
            ? Color(0xffFFCC00)
            : Color(0xff0066FF);
      case 'SHIFT_LOCATION':
        return Color(0xff00C6E1);
      case 'OTHERCALL':
        return cl000000;
      case 'NEW CUSTOMER':
        return Colors.blue[600]!;
      case 'EXISTING CUSTOMER':
        return Colors.blue[600]!;
      case 'PRODUCT RETURN':
        return Color(0xff00DA30);
      case 'SERVICE_REQUEST':
        return Colors.orange[600]!;
      case 'NEW_CONNECTION':
        return Colors.purple[600]!;
      case 'CALL_BACK':
        return Color(0xffFF41C9);
      case 'CANCELLED':
        return Colors.red[600]!;
      case 'RESCHEDULED':
        return Colors.amber[600]!;
      default:
        return Colors.grey[600]!;
    }
  }

  // Method to get display friendly call type text
  String getDisplayCallType(String callType) {
    switch (callType.toUpperCase()) {
      case 'TICKET':
        return 'Tickets Raised';
      case 'PHONEORDER':
        return 'Phone Order';
      case 'SHIFT_LOCATION':
        return 'Location Shifted';
      case 'OTHERCALL':
        return 'Other';
      case 'NEW CUSTOMER':
        return 'New Customer';
      case 'EXISTING CUSTOMER':
        return 'Existing Customer';
      case 'PRODUCT RETURN':
        return 'Return Product';
      case 'SERVICE_REQUEST':
        return 'Service Request';
      case 'NEW_CONNECTION':
        return 'New Connection';
      case 'CALL_BACK':
        return 'Call Back';
      case 'CANCELLED':
        return 'Cancelled Orders';
      case 'RESCHEDULED':
        return 'Rescheduled Orders';
      default:
        return callType;
    }
  }
  String getDisplayCallTypeIcons(String callType) {
    switch (callType.toUpperCase()) {
      case 'TICKET':
        return 'assets/web/icons/ticket.png';
      case 'PHONEORDER':
        return 'assets/web/icons/phoneoRDERbLACKcOLOR.png';
      case 'SHIFT_LOCATION':
        return 'assets/web/icons/locationShiftedBlbColor.jpg';
      case 'OTHERCALL':
        return 'assets/web/customer_care/otherIcon.png';
      case 'NEW CUSTOMER':
        return 'assets/icons/newCustomerBlkColor.png';
      case 'EXISTING CUSTOMER':
        return 'assets/icons/newCustomerBlkColor.png';
      case 'PRODUCT RETURN':
        return 'assets/icons/return_product_img.png';
      case 'SERVICE_REQUEST':
        return 'assets/web/icons/serviceBlKcOLORIcons.jpg';
      case 'NEW_CONNECTION':
        return 'assets/web/icons/newCusBlkColor.jpg';
      case 'CALL_BACK':
        return 'assets/icons/call.png';
      case 'CANCELLED':
        return 'assets/icons/canceldsricon.png';
        case 'CANCELLED_ORDER':
        return 'assets/icons/canceldsricon.png';
      case 'RESCHEDULED':
        return 'assets/web/icons/reschedule.pngs';
      default:
        return callType;
    }
  }

  // Build assignee chip
  Widget buildAssigneeChip(String assignee) {
    print(assignee);
    print("assigneeassignee");
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue[200]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.account_circle, size: 14, color: Colors.blue[600]),
          const SizedBox(width: 4),
          Text(
            assignee,
            style: GoogleFonts.poppins(
              color: Colors.blue[700],
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Build status chip with optional onTap callback
  Widget buildStatusChip(String status, {VoidCallback? onTap, bool showDropdown = true}) {
    Color backgroundColor;
    Color textColor;
    Color borderColor;
    IconData? icon;
    Image? image;

    switch (status.toLowerCase()) {
      case 'pending':
        backgroundColor = Color(0xFFFFCC80);
        textColor = Colors.white;
        borderColor = Color(0xFFFFCC80);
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
        backgroundColor = Color(0xFF7986CB);
        textColor = Colors.white;
        borderColor =Color(0xFF7986CB) ;
        icon = Icons.person;
        break;
                case 'completed':
        backgroundColor = Color(0xFF4CAF50);
        textColor = Colors.white;
        borderColor = Color(0xFF4CAF50);
        icon = Icons.check_circle;
        break;
      case 'cancelled':
      case 'cancel':
        backgroundColor = const Color(0xFFEF5350);
        textColor = Colors.white;
        borderColor = const Color(0xFFEF5350);
        icon = Icons.cancel;
        break;
      case 'rescheduled':
      case 'reschedule':
        backgroundColor = const Color(0xFF78909C);
        textColor = Colors.white;
        borderColor = const Color(0xFF78909C);
        icon = Icons.update;
        break;
        default:
        backgroundColor = Colors.grey[50]!;
        textColor = Colors.grey[700]!;
        borderColor = Colors.grey[200]!;
        icon = Icons.info;
    }
    print('Building status widget with status: $status');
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
          if (showDropdown) ...[
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down, size: 18, color: textColor),
          ],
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

  // Handle status change with optional remark dialog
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
              print("hbwfvujhwrbg " + docId);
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

  // Actual status change logic
  // Future<void> changeStatus(
  //     String docId, String newStatus, String callType, BuildContext context,
  //     {String? remark}) async {
  //   print(
  //       "changeStatus called: docId=$docId, newStatus=$newStatus, callType=$callType");

  //   final pendingTasksProvider =
  //       Provider.of<PendingTasksProvider>(context, listen: false);

  //   // Store original status for rollback in case of failure
  //   String? originalStatus;
  //   String? originalAttendingBy;
  //   String? originalCalledBy;
  //   String? originalCalledDate;
  //   String? originalCalledTime;

  //   try {
  //     // Find the task and store original values
  //     final taskIndex = pendingTasksProvider.pendingTaskList
  //         .indexWhere((task) => task.id == docId);
  //     if (taskIndex == -1) {
  //       print("Task not found: $docId");
  //       return;
  //     }

  //     ActivityModel task = pendingTasksProvider.pendingTaskList[taskIndex];
  //     originalStatus = task.calledStatus;
  //     originalAttendingBy = task.attentingBy;
  //     originalCalledBy = task.calledBy;
  //     originalCalledDate = task.calledDate;
  //     originalCalledTime = task.calledTime;

  //     // Update local state immediately for optimistic UI
  //     await _updateLocalTaskState(task, newStatus, callType, context);

  //     // Show success message immediately
  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text('Status updated to $newStatus'),
  //           backgroundColor: Colors.green,
  //           duration: const Duration(seconds: 2),
  //           behavior: SnackBarBehavior.floating,
  //         ),
  //       );
  //     }

  //     // Then update server in background
  //     await _updateServerStatus(
  //         docId, newStatus, callType, pendingTasksProvider, context, task,
  //         remark: remark);

  //     // Refresh counts in background without showing loading
  //     _refreshCountsInBackground(pendingTasksProvider, callType, task);
  //   } catch (e) {
  //     print("Error changing status: $e");

  //     // Rollback local changes on failure
  //     if (originalStatus != null) {
  //       final taskIndex = pendingTasksProvider.pendingTaskList
  //           .indexWhere((task) => task.id == docId);
  //       if (taskIndex != -1) {
  //         final task = pendingTasksProvider.pendingTaskList[taskIndex];
  //         task.calledStatus = originalStatus;
  //         task.attentingBy = originalAttendingBy ?? "";
  //         task.calledBy = originalCalledBy ?? "";
  //         task.calledDate = originalCalledDate ?? "";
  //         task.calledTime = originalCalledTime ?? "";
  //         pendingTasksProvider.notifyListeners();
  //       }
  //     }

  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text("Failed to update status: $e"),
  //           backgroundColor: Colors.red,
  //           duration: const Duration(seconds: 3),
  //         ),
  //       );
  //     }
  //   }
  // }

  Future<void> changeStatus(
      String docId, String newStatus, String callType, BuildContext context,
      {String? remark, ActivityModel? activity}) async {
    print(
        "changeStatus called: docId=$docId, newStatus=$newStatus, callType=$callType");

    final pendingTasksProvider =
        Provider.of<PendingTasksProvider>(context, listen: false);
    final activityLogsProvider =
        Provider.of<ActivityLogsProvider>(context, listen: false);

    String? originalStatus;
    String? originalAttendingBy;
    String? originalCalledBy;
    String? originalCalledDate;
    String? originalCalledTime;

    ActivityModel? task;
    bool isFromPendingList = false;

    try {
      final taskIndex =
          pendingTasksProvider.pendingTaskList.indexWhere((t) => t.id == docId);

      if (taskIndex != -1) {
        task = pendingTasksProvider.pendingTaskList[taskIndex];
        isFromPendingList = true;
        print("Task found in pendingTaskList");
      } else {
        final logIndex =
            activityLogsProvider.ThreeitemfilteractivityLogsList.indexWhere(
                (t) => t.id == docId);
        if (logIndex != -1) {
          task = activityLogsProvider.ThreeitemfilteractivityLogsList[logIndex];
          print("Task found in ThreeitemfilteractivityLogsList");
        } else {
          // ✅ STEP 3: Full activityLogsList-ൽ നോക്കുക
          final fullLogIndex = activityLogsProvider.activityLogsList
              .indexWhere((t) => t.id == docId);
          if (fullLogIndex != -1) {
            task = activityLogsProvider.activityLogsList[fullLogIndex];
            print("Task found in activityLogsList");
          }
        }
      }


      if (task == null && activity != null) {
        task = activity;
        print("Using activity parameter as task");
      }

      if (task == null) {
        print("Task not found anywhere: $docId");
        return;
      }

      // Store original values for rollback
      originalStatus = task.calledStatus;
      originalAttendingBy = task.attentingBy;
      originalCalledBy = task.calledBy;
      originalCalledDate = task.calledDate;
      originalCalledTime = task.calledTime;

      await _updateLocalTaskState(task, newStatus, callType, context);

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

      // Server update
      await _updateServerStatus(
          docId, newStatus, callType, pendingTasksProvider, context, task,
          remark: remark);

      // Refresh counts
      _refreshCountsInBackground(pendingTasksProvider, callType, task);
    } catch (e) {
      print("Error changing status: $e");

      // Rollback
      if (task != null && originalStatus != null) {
        task.calledStatus = originalStatus;
        task.attentingBy = originalAttendingBy ?? "";
        task.calledBy = originalCalledBy ?? "";
        task.calledDate = originalCalledDate ?? "";
        task.calledTime = originalCalledTime ?? "";

        if (isFromPendingList) {
          pendingTasksProvider.notifyListeners();
        }
        activityLogsProvider.notifyListeners();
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

  // Update local task state immediately for optimistic UI
  // Future<void> _updateLocalTaskState(ActivityModel task, String newStatus,
  //     String callType, BuildContext context) async {
  //   // Get user info for local updates
  //   final prefs = await SharedPreferences.getInstance();
  //   String userName = prefs.getString('user_name') ?? 'Unknown';
  //   String userID = prefs.getString('id') ?? 'Unknown';

  //   final now = DateTime.now().toLocal();
  //   final dateFormatter = DateFormat('yyyy-MM-dd');
  //   final timeFormatter = DateFormat('HH:mm:ss');

  //   // Update task properties based on new status
  //   if (newStatus == "Attending") {
  //     task.calledStatus = "ATTENDING";
  //     task.attentingBy = userName;
  //     task.calledBy = "";
  //     // task.attentingDate = dateFormatter.format(now);
  //     // task.attentingTime = timeFormatter.format(now);
  //   } else if (newStatus == "Pending") {
  //     task.calledStatus = "Pending";
  //     task.calledBy = "";
  //     task.attentingBy = "";
  //     task.calledDate = "";
  //     task.calledTime = "";
  //     // task.attentingDate = "";
  //     // task.attentingTime = "";
  //   } else if (newStatus == "Completed") {
  //     // Check if Phone Order is Rescheduled or Cancelled - allow Completed
  //     bool isPhoneOrderRescheduledOrCancelled =
  //         callType.toUpperCase() == 'PHONEORDER' &&
  //             (task.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED' ||
  //                 task.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED');

  //     // Check if it's a restricted call type that shouldn't allow Completed
  //     // Logic: Allow Completed for almost all types now as per requirement to fix "Mark as Completed"
  //     bool isRestrictedCallType = (callType.toUpperCase() == 'PHONEORDER' &&
  //             !isPhoneOrderRescheduledOrCancelled) ||
  //         callType.toUpperCase() == 'SHIFT_LOCATION' ||
  //         callType.toUpperCase() == 'PRODUCT RETURN' ||
  //         callType.toUpperCase() == 'NEW_CUSTOMER' ||
  //         callType.toUpperCase() == 'SERVICE_REQUEST' ||
  //         callType.toUpperCase() == 'NEW_CONNECTION' ||
  //         callType.toUpperCase() == 'OTHERCALL';

  //     // Only apply Completed status if not restricted
  //     if (!isRestrictedCallType) {
  //       task.calledStatus = "Completed";
  //       task.calledBy = userName;
  //       task.calledDate = dateFormatter.format(now);
  //       task.calledTime = timeFormatter.format(now);
  //     }
  //   }

  //   // Notify listeners to update UI immediately
  //   final pendingTasksProvider =
  //       Provider.of<PendingTasksProvider>(context, listen: false);
  //   pendingTasksProvider.notifyListeners();
  //   final activityLogsProvider =
  //       Provider.of<ActivityLogsProvider>(context, listen: false);

  //   final logIndex =
  //       activityLogsProvider.ThreeitemfilteractivityLogsList.indexWhere(
  //           (t) => t.id == task.id);
  //   if (logIndex != -1) {
  //     activityLogsProvider.ThreeitemfilteractivityLogsList[logIndex]
  //         .calledStatus = task.calledStatus;
  //     activityLogsProvider.notifyListeners();
  //   }
  // }

  Future<void> _updateLocalTaskState(ActivityModel task, String newStatus,
      String callType, BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString('user_name') ?? 'Unknown';

    final now = DateTime.now().toLocal();
    final dateFormatter = DateFormat('yyyy-MM-dd');
    final timeFormatter = DateFormat('HH:mm:ss');

    final String rootDocId = (task.id.contains('_') && RegExp(r'_\d{10,}$').hasMatch(task.id))
        ? task.id.substring(0, task.id.lastIndexOf('_'))
        : (task.id.contains('_') ? task.id.split('_').first : task.id);

    void applyStatusToActivity(ActivityModel m) {
      if (newStatus == "Attending") {
        m.calledStatus = "ATTENDING";
        m.attentingBy = userName;
        m.calledBy = "";
      } else if (newStatus == "Pending") {
        m.calledStatus = "Pending";
        m.calledBy = "";
        m.attentingBy = "";
        m.calledDate = "";
        m.calledTime = "";
      } else if (newStatus == "Completed") {
        bool isPhoneOrderRescheduledOrCancelled =
            callType.toUpperCase() == 'PHONEORDER' &&
                (m.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED' ||
                    m.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED');

        bool isRestrictedCallType = (callType.toUpperCase() == 'PHONEORDER' &&
                !isPhoneOrderRescheduledOrCancelled) ||
            callType.toUpperCase() == 'SHIFT_LOCATION' ||
            callType.toUpperCase() == 'PRODUCT RETURN' ||
            callType.toUpperCase() == 'NEW_CUSTOMER' ||
            callType.toUpperCase() == 'SERVICE_REQUEST' ||
            callType.toUpperCase() == 'NEW_CONNECTION' ||
            callType.toUpperCase() == 'OTHERCALL';

        if (!isRestrictedCallType) {
          m.calledStatus = "Completed";
          m.calledBy = userName;
          m.calledDate = dateFormatter.format(now);
          m.calledTime = timeFormatter.format(now);
        }
      }
    }

    bool isSibling(ActivityModel other) {
      if (other.id == task.id) return true;
      final String otherRootId = (other.id.contains('_') && RegExp(r'_\d{10,}$').hasMatch(other.id))
          ? other.id.substring(0, other.id.lastIndexOf('_'))
          : (other.id.contains('_') ? other.id.split('_').first : other.id);
      if (otherRootId == rootDocId) return true;
      if (task.phoneOrderId.isNotEmpty && other.phoneOrderId == task.phoneOrderId) return true;
      if (task.orderNumber.isNotEmpty && task.orderNumber != '-' && other.orderNumber == task.orderNumber) return true;
      return false;
    }

    applyStatusToActivity(task);

    // ✅ PendingTasksProvider notify & sibling sync
    final pendingTasksProvider =
        Provider.of<PendingTasksProvider>(context, listen: false);
    for (var t in pendingTasksProvider.pendingTaskList) {
      if (isSibling(t)) {
        applyStatusToActivity(t);
      }
    }
    for (var t in pendingTasksProvider.filterpendingTaskList) {
      if (isSibling(t)) {
        applyStatusToActivity(t);
      }
    }
    pendingTasksProvider.notifyListeners();

    // ✅ ActivityLogsProvider — ThreeitemfilteractivityLogsList & activityLogsList sync
    try {
      final activityLogsProvider =
          Provider.of<ActivityLogsProvider>(context, listen: false);

      for (var t in activityLogsProvider.ThreeitemfilteractivityLogsList) {
        if (isSibling(t)) {
          applyStatusToActivity(t);
        }
      }

      for (var t in activityLogsProvider.activityLogsList) {
        if (isSibling(t)) {
          applyStatusToActivity(t);
        }
      }

      activityLogsProvider.notifyListeners();
    } catch (e) {
      print("ActivityLogsProvider sync error: $e");
    }
  }

  // Update server status in background
  Future<void> _updateServerStatus(
      String docId,
      String newStatus,
      String callType,
      PendingTasksProvider pendingTasksProvider,
      BuildContext context,
      ActivityModel activity,
      {String? remark}) async {
    // Check if Phone Order is Rescheduled or Cancelled - use different API
    if (callType.toUpperCase() == 'PHONEORDER' &&
        (activity.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED' ||
            activity.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED')) {
      print(
          "Phone order with special status: ${activity.phoneOrderDeliveryStatus}");
      await pendingTasksProvider.changeCallingStatusCancelledOrder(
          newStatus, docId);
      return;
    }

    switch (callType.toUpperCase()) {
      case 'TICKET':
        await pendingTasksProvider.changeCallingStatus(newStatus, docId,
            remark: remark);
        break;
      case 'CALL_BACK':
        await pendingTasksProvider.changeCallingStatus(newStatus, docId,
            remark: remark);
        break;
      case 'PHONEORDER':
        await pendingTasksProvider
            .changeCallingStatusForPhoneorder(newStatus, docId, remark: remark);
        break;
      case 'SERVICE_REQUEST':
        await pendingTasksProvider.changeCallingStatusForServiceRequest(
            newStatus, docId, context,
            remark: remark);
        break;
      case 'OTHERCALL':
        await pendingTasksProvider.changeCallingStatusForOtherCall(
            newStatus, docId, context,
            remark: remark);
        break;
      case 'NEW_CUSTOMER':
        await pendingTasksProvider.changeCallingStatusForNewCustomer(
            newStatus, docId, context,
            remark: remark);
        break;
      case 'SHIFT_LOCATION':
        await pendingTasksProvider.changeCallingStatusForShiftLocation(
            newStatus, docId, context,
            remark: remark);
        break;
      case 'PRODUCT RETURN':
        await pendingTasksProvider.changeCallingStatusForOtherCall(
            newStatus, docId, context,
            remark: remark);
        break;
      case 'NEW_CONNECTION':
        await pendingTasksProvider.changeCallingStatus(newStatus, docId,
            remark: remark);
        break;
      case 'EXISTING CUSTOMER':
        await pendingTasksProvider.changeCallingStatus(newStatus, docId,
            remark: remark);
        break;
      case 'CANCELLED_ORDER':
      case 'CANCELLED':
        await pendingTasksProvider.changeCallingStatusCancelledOrder(
            newStatus, docId,
            remark: remark);
        break;
      case 'RESCHEDULED_ORDER':
      case 'RESCHEDULED':
        await pendingTasksProvider.changeCallingStatusCancelledOrder(
            newStatus, docId,
            remark: remark);
        break;
      case 'MARK VACATION':
        await pendingTasksProvider.changeCallingStatus(newStatus, docId,
            remark: remark);
        break;
      default:
        print("Unknown call type: $callType");
        return;
    }
  }

  // Refresh counts in background without showing loading
  void _refreshCountsInBackground(PendingTasksProvider pendingTasksProvider,
      String callType, ActivityModel activity) {
    // Add a small delay to ensure server update completes first
    Future.delayed(const Duration(milliseconds: 500), () async {
      try {
        // Check if Phone Order is Rescheduled or Cancelled - fetch special counts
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
        print("Error refreshing counts: $e");
      }
    });
  }

  // Build status change dialog
  Widget buildStatusChangeDialog(String currentStatus, String docId,
      String callType, BuildContext context, ActivityModel activity,
      {Widget? child}) {
    // ✅ FIX: Always use the actual status from activity object, not the parameter
    // This ensures consistent status display across all views (All, Cancelled, Rescheduled)
    String actualStatus = (activity.calledStatus?.isNotEmpty == true)
        ? activity.calledStatus!
        : currentStatus;

    print(
        "buildStatusChangeDialog called with: status=$actualStatus (from activity), parameter=$currentStatus, docId=$docId, callType=$callType");
    return PopupMenuButton<String>(
      child: child ?? buildStatusChip(actualStatus),
      onSelected: (newStatus) async {
        print("Status change selected: $newStatus");
        if (newStatus != actualStatus) {
          await _handleStatusSelection(
              newStatus, docId, callType, context, activity);
        }
      },
      itemBuilder: (context) {
        List<PopupMenuEntry<String>> items = [];

        print(callType.toUpperCase());
        print(activity.phoneOrderDeliveryStatus.toUpperCase());
        print("statussssssedddddd");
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
              const PopupMenuItem(
                value: 'Pending',
                child: Row(
                  children: [
                    Image(
                      image: AssetImage(
                        "assets/web/pending_icon.png",
                      ),
                      height: 15,
                      width: 15,
                    ),
                    SizedBox(width: 8),
                    Text('Mark as Pending'),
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
                    Icon(Icons.person, size: 16, color: Colors.purple[700]),
                    const SizedBox(width: 8),
                    Text('Mark as Attending'),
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
                    Image(
                      image: AssetImage(
                        "assets/web/pending_icon.png",
                      ),
                      height: 15,
                      width: 15,
                    ),
                    const SizedBox(width: 8),
                    Text('Mark as Pending'),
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
                    Icon(Icons.person, size: 16, color: Colors.purple[700]),
                    const SizedBox(width: 8),
                    Text('Mark as Attending'),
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
                        size: 16, color: Colors.green[700]),
                    const SizedBox(width: 8),
                    Text('Mark as Completed'),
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

  // Build edit button with activity parameter for different call type flows
  Widget buildEditButton(
      ActivityModel activity, bool isEditDetails, BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider1, child) {
        Color buttonColor = const Color(0xff008ED0);
        Color textColor = Colors.white;

        final bool isReassign = activity.otherCallStatus == "REASSIGN" ||
            activity.customerStatus == "REASSIGN" ||
            activity.calledStatus == "REASSIGN" ||
            activity.acknowledgmentStatus == "REJECTED";
        if (isReassign) {
          buttonColor = const Color(0xFFE65100);
          textColor = Colors.white;
        }

        return Consumer<CustomerCareWebMainProvider>(
            builder: (context, value10, child) {
          return InkWell(
              onTap: () async {
                print('Handling edit flow for call type: ${activity.callType}');
                _handleEditFlow(activity, isEditDetails, context, value10);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: buttonColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset('assets/web/icons/editbutton.png',
                        width: 16, height: 16, color: textColor),
                    const SizedBox(width: 4),
                    Text(
                      isReassign ? 'Reassign' : 'Edit',
                      style: GoogleFonts.poppins(
                        color: textColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ));
        });
      },
    );
  }

  // Handle different edit flows based on call type
  void _handleEditFlow(ActivityModel activity, bool isEditDetails,
      BuildContext context, CustomerCareWebMainProvider provider) {
    print('Handling edit flow for call type: ${activity.callType}');

    switch (activity.callType.toUpperCase()) {
      case 'TICKET':
        _handleTicketEdit(activity, context, provider);
        break;
      case 'PHONEORDER':
        _handlePhoneOrderEdit(activity, isEditDetails, context, provider);
        break;
      case 'SHIFT_LOCATION':
        _handleLocationShiftEdit(activity, context, provider);
        break;
      case 'SERVICE_REQUEST':
        _handleServiceRequestEdit(activity, context, provider);
        break;
      case 'NEW CUSTOMER':
        _handleNewCustomerEdit(activity, context, provider);
        break;
      case 'EXISTING CUSTOMER':
        _handleExistingCustomerEdit(activity, context, provider);
        break;
      case 'PRODUCT RETURN':
        _handleProductReturnEdit(activity, context, provider);
        break;
      case 'NEW_CONNECTION':
        _handleNewConnectionEdit(activity, context, provider);
        break;
      case 'OTHERCALL':
        _handleOtherCallEdit(activity, context, provider);
        break;
      case 'CALL_BACK':
        _handleCallBackEdit(activity, context, provider);
        break;
      default:
        _showDefaultEditDialog(activity, context);
    }
  }

  // TICKET edit flow - using raise_a_ticket dialog
  void _handleTicketEdit(ActivityModel activity, BuildContext context,
      CustomerCareWebMainProvider provider) {
    provider.initializeTicketData(
      mainIssue: activity.mainIssue,
      subIssue: activity.subIssue,
      subDetailsIssue: activity.subDetailIssue,
      briefComplaint: activity.complaintBrief,
      customerMessage: activity.customerMessage,
      assignedTo: activity.assignedTo,
      photo: activity.photo,
    );

    final bool isReassign = activity.otherCallStatus == "REASSIGN" ||
        activity.acknowledgmentStatus == "REJECTED";

    showDialog(
      context: context,
      builder: (context) {
        return raise_a_ticket(
          id: (activity.ticketId != null && activity.ticketId.toString().isNotEmpty)
              ? activity.ticketId.toString()
              : activity.id,
          customerMessage: activity.customerMessage,
          mainIssue: activity.mainIssue,
          subIssue: activity.subIssue,
          subDetailsIssue: activity.subDetailIssue,
          briefComplaint: activity.complaintBrief,
          assignedTo: activity.assignedTo,
          photo: activity.photo,
          isReassign: isReassign,
        );
      },
    );
  }

  // Phone Order edit flow - using PhoneOrderPage_CustomerCareWeb
  void _handlePhoneOrderEdit(ActivityModel activity, bool isEditDetails,
      BuildContext context, CustomerCareWebMainProvider provider) async {
    print("🔵 Step 1: Starting phone order edit");

    showLoaderDialog(context);
    try {
      // Update phone order data in provider
      await provider.updatePhoneOrder(activity);
      print("🔵 Step 2: updatePhoneOrder completed");

      // Verify the data is actually set
      if (provider.selectedProductsForCC.isNotEmpty) {
        for (int i = 0; i < provider.selectedProductsForCC.length; i++) {
          print(
              "🔵 Product1111111 ${i}: ${provider.selectedProductsForCC[i].productName}, Controller: '${provider.selectedProductsForCC[i].proQuantity.text}'");
        }
      }

      // Force multiple notifyListeners to ensure all consumers update
      provider.notifyListeners();
      await Future.delayed(const Duration(milliseconds: 50));
      provider.notifyListeners();
      await Future.delayed(const Duration(milliseconds: 50));
      provider.notifyListeners();

      print("🔵 Step 3: Multiple notifyListeners called");

      // Get ActivityLogsProvider and set selected customer details
      final activityPro =
          Provider.of<ActivityLogsProvider>(context, listen: false);
      activityPro.selectedCustomerRegion = activity.customerRegion;
      activityPro.selectedCustomerID = activity.customerId;
      activityPro.selectedCustomerRouteId = activity.customerRoute;

      print("🔵 Step 4: About to navigate - final check:");
      if (provider.selectedProductsForCC.length > 2) {
        print(
            "🔵 Five Gallon Bottle quantity before nav: '${provider.selectedProductsForCC[2].proQuantity.text}'");
      }
      await provider.fetchPhoneOrderJobRoles();
      await provider.getAllProducts(
        activity.customerRegion,
        activity.customerPrice.toString(),
      );
    } catch (e) {
      print("Error in _handlePhoneOrderEdit: $e");
    } finally {
      hideLoader(context);
    }

    final bool isReassign = activity.phoneOrderDeliveryStatus == "REASSIGN" ||
        activity.otherCallStatus == "REASSIGN" ||
        activity.calledStatus == "REASSIGN" ||
        activity.acknowledgmentStatus == "REJECTED";

    final String targetId = (activity.phoneOrderId != null && activity.phoneOrderId.toString().isNotEmpty)
        ? activity.phoneOrderId.toString()
        : activity.id;

    // Navigate to phone order edit screen
    callNext(
      PhoneOrderPage_CustomerCareWeb(
        isEditDetails: isEditDetails,
        region: activity.customerRegion,
        cusID: activity.customerId,
        docID: targetId,
        isEdit: true,
        isReassign: isReassign,
        routeId: activity.customerRoute,
        cusDsrBottles: activity.customerDsrBottles ?? 0,
        routeNo: activity.customerRoute,
        customerCode: activity.customerCode,
      ),
      context,
    );
  }

  // Shift Location edit flow - using ShiftCustomer_showDialogue
  void _handleLocationShiftEdit(ActivityModel activity, BuildContext context,
      CustomerCareWebMainProvider provider) async {
    print("=== [DEBUG START] _handleLocationShiftEdit ===");
    print("Activity ID: ${activity.id}");
    print("Assigned To: ${activity.assignedTo}");
    print("Customer ID: ${activity.customerId}");
    print("Customer Region: ${activity.customerRegion}");
    print("Assigned Route: ${activity.assignedRoute}");

    showLoaderDialog(context);
    try {
      // 1. Trigger Data Fetching
      print("1. Calling fetchRegionsForLocation()...");
      await provider.fetchRegionsForLocation();
      await provider.getRegionsForAddNewCustomer();

      // 2. Map existing data to controllers/variables
      print("2. Calling updateShiftLocation()...");
      provider.updateShiftLocation(activity, context);

      // 3. Set editing mode flag
      provider.isEditing = true;
      print("3. provider.isEditing set to: ${provider.isEditing}");

      // 4. Fetch job roles
      print("4. Calling fetchShiftLocationJobRoles()...");
      await provider.fetchShiftLocationJobRoles();

      // 5. Load in-hand product data
      if (activity.customerId.isNotEmpty) {
        print("5. Calling loadInHandProductData()...");
        final custPro =
            Provider.of<CustomerDetailsProvider>(context, listen: false);
        await custPro.loadInHandProductData(activity.customerId);
      }
    } catch (e) {
      print("Error in _handleLocationShiftEdit: $e");
    } finally {
      hideLoader(context);
    }

    print("5. Attempting to open dialog...");

    // Using addPostFrameCallback ensures that all provider state updates
    // and notifyListeners() finish processing before the dialog is built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print(
          "6. Inside post-frame callback: Opening ShiftCustomer_showDialogue");

      showDialog(
        context: context,
        builder: (BuildContext context) {
          return ShiftCustomer_showDialogue(
            cusID: activity.customerId,
            docId: activity.id,
            isEditing: true,
            region: activity.customerRegion ?? "No Region",
            // Fall back to customerRoute when assignedRoute is empty
            routeId: (activity.assignedRoute?.isNotEmpty == true)
                ? activity.assignedRoute!
                : activity.customerRoute ?? '',
          );
        },
      );
    });
    print("=== [DEBUG END] _handleLocationShiftEdit ===");
  }

  // Service Request edit flow - using ServiceRequestForCustomerCare
  void _handleServiceRequestEdit(ActivityModel activity, BuildContext context,
      CustomerCareWebMainProvider provider) async {
    showLoaderDialog(context);
    try {
      // Fetch complaint categories first, then service request data for editing
      await provider.fetchComplaintCategories();
      await provider.fetchServiceRequestDataToEdit(activity.id);
    } catch (e) {
      print("Error in _handleServiceRequestEdit: $e");
    } finally {
      hideLoader(context);
    }

    // Navigate to ServiceRequestForCustomerCare screen\\

    final String targetId = (activity.serviceRequestId.isNotEmpty)
        ? activity.serviceRequestId
        : activity.id;

    final bool isReassign = activity.customerStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.calledStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.otherCallStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.acknowledgmentStatus.trim().toUpperCase() == "REJECTED";

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return ServiceRequestForCustomerCare(
          cusID: activity.customerId,
          requestId: targetId,
          isReassign: isReassign,
        );
      },
    );

    print("Service request edit initiated for: $targetId (isReassign: $isReassign)");
  }

  // New Customer edit flow - using CustomerFormScreen
  void _handleNewCustomerEdit(ActivityModel activity, BuildContext context,
      CustomerCareWebMainProvider provider) async {
    showLoaderDialog(context);
    try {
      // Fetch data for editing the customer
      await provider.getCoupenProducts(activity.customerRegion);

      await provider.fetchDataForEdit(context, activity.id);

      // Print debug information
      print(
          "${activity.id} trestttttttttt ${provider.bottlePriceController.text}  ${provider.weeklyConsumptionController.text}   ${provider.regionName}");

      // Fetch routes for the selected region
      await provider.fetchRoutes(context, provider.regionName);

      // Fetch bottle price calculation based on weekly consumption
      await provider
          .fetchBottlePriceCalculation(provider.weeklyConsumptionController.text);
    } catch (e) {
      print("Error in _handleNewCustomerEdit: $e");
    } finally {
      hideLoader(context);
    }

    final bool isReassign = activity.customerStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.calledStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.otherCallStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.acknowledgmentStatus.trim().toUpperCase() == "REJECTED";

    // Navigate to CustomerFormScreen for editing
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CustomerFormScreen(
          id: activity.id,
          from: "New",
          isEditing: true,
          isReassign: isReassign,
          existingMobileNumbers: provider.fetchedMobileNumbers,
          existingWhatsAppIndexes: {}, // First mobile number is WhatsApp
          existingManualWhatsApp: provider.fetchedWhatsAppNumbers,
        ),
      ),
    );
  }

  // Existing Customer edit flow - using CustomerFormScreen
  void _handleExistingCustomerEdit(ActivityModel activity, BuildContext context,
      CustomerCareWebMainProvider provider) async {
    showLoaderDialog(context);
    try {
      // Fetch data for editing the customer
      await provider.getCoupenProducts(activity.customerRegion);

      await provider.fetchDataForEdit(context, activity.id);

      // Print debug information
      print(
          "${activity.id} trestttttttttt ${provider.bottlePriceController.text}  ${provider.weeklyConsumptionController.text}   ${provider.regionName}");

      // Fetch routes for the selected region
      await provider.fetchRoutes(context, provider.regionName);

      // Fetch bottle price calculation based on weekly consumption
      await provider
          .fetchBottlePriceCalculation(provider.weeklyConsumptionController.text);
    } catch (e) {
      print("Error in _handleExistingCustomerEdit: $e");
    } finally {
      hideLoader(context);
    }

    final bool isReassign = activity.customerStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.calledStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.otherCallStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.acknowledgmentStatus.trim().toUpperCase() == "REJECTED";

    // Navigate to CustomerFormScreen for editing
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CustomerFormScreen(
          id: activity.id,
          from: "Existing",
          isEditing: true,
          isReassign: isReassign,
          existingMobileNumbers: provider.fetchedMobileNumbers,
          existingWhatsAppIndexes: {}, // First mobile number is WhatsApp
          existingManualWhatsApp: provider.fetchedWhatsAppNumbers,
        ),
      ),
    );
  }

  // Product Return edit flow - using ReturnProductShowDialog
  void _handleProductReturnEdit(ActivityModel activity, BuildContext context,
      CustomerCareWebMainProvider provider) async {
    // Check if editing is allowed for completed orders
    if (activity.phoneOrderDeliveryStatus.toUpperCase() == "COMPLETED") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Editing is not allowed for completed orders."),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      return; // Exit early
    }

    // Load in-hand product data and initialize return product
    final custPro =
        Provider.of<CustomerDetailsProvider>(context, listen: false);
    await custPro.loadInHandProductData(activity.customerId);
    provider.initializeReturnProduct(
        activity.customerId, activity.id, activity);

    final bool isReassign = activity.customerStatus.toUpperCase() == 'REASSIGN' ||
        activity.calledStatus.toUpperCase() == 'REASSIGN' ||
        activity.otherCallStatus.toUpperCase() == 'REASSIGN' ||
        activity.returnStatus.toUpperCase() == 'REASSIGN' ||
        activity.acknowledgmentStatus.toUpperCase() == 'REJECTED';

    // Show return product dialog
    showDialog(
      context: context,
      builder: (context) {
        return ReturnProductShowDialog(
          routeID: activity.assignedRoute,
          customerId: activity.customerId,
          docId: activity.id,
          routeNo: activity.customerRoute,
          region: activity.customerRegion,
          isReassign: isReassign,
        );
      },
    );
  }

  // New Connection edit flow - using CustomerFormScreen
  void _handleNewConnectionEdit(ActivityModel activity, BuildContext context,
      CustomerCareWebMainProvider provider) async {
    showLoaderDialog(context);
    try {
      // Fetch data for editing the new connection
      await provider.fetchDataForEdit(context, activity.id);
      await provider.getCoupenProducts(activity.customerRegion);
      // Print debug information
      print(activity.id + "trestttttttttt");
      print(activity.customerRegion + "eeeeeeeeeeeeee");

      // Fetch bottle price calculation
      await provider.fetchBottlePriceCalculation(provider.bottlePriceController.text);
    } catch (e) {
      print("Error in _handleNewConnectionEdit: $e");
    } finally {
      hideLoader(context);
    }

    final bool isReassign = activity.customerStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.calledStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.acknowledgmentStatus.trim().toUpperCase() == "REJECTED";

    // Navigate to CustomerFormScreen for new connection editing
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CustomerFormScreen(
          id: activity.id,
          from: "New Connection",
          isEditing: true,
          isReassign: isReassign,
          existingMobileNumbers: provider.fetchedMobileNumbers,
          existingWhatsAppIndexes: {}, // First mobile number is WhatsApp
          existingManualWhatsApp: provider.fetchedWhatsAppNumbers,
        ),
      ),
    );
  }

  void _handleOtherCallEdit(ActivityModel activity, BuildContext context,
      CustomerCareWebMainProvider provider) async {
    print("🔵 Starting other call edit for: ${activity.id}");

    showLoaderDialog(context);
    try {
      // Fetch job roles first
      await provider.fetchOtherCallJobRoles();

      // Fetch other call data for editing
      await provider.fetchOtherCallDataToEdit(activity.id);
    } catch (e) {
      print("Error in _handleOtherCallEdit: $e");
    } finally {
      hideLoader(context);
    }

    // Note: Agents are loaded dynamically when job role is selected in the dialog
    // So we don't need to fetch them here - they'll be loaded when the user selects a job role

    final bool isReassign = activity.otherCallStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.customerStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.calledStatus.trim().toUpperCase() == "REASSIGN" ||
        activity.acknowledgmentStatus.trim().toUpperCase() == "REJECTED";

    print("🔵 Other call data loaded, showing dialog (isReassign: $isReassign)");

    // Show other call dialog with edit mode
    await showDialog(
      context: context,
      builder: (context) {
        return OtherCallForCustomerCare(
          cusId: activity.customerId,
          route: activity.customerRoute ?? activity.assignedRoute ?? '',
          routeId: activity.assignedRoute ?? '',
          docId: activity.id, // Pass docId for edit mode
          isReassign: isReassign,
        );
      },
    );
  }

  void _handleCallBackEdit(ActivityModel activity, BuildContext context,
      CustomerCareWebMainProvider provider) {
    // TODO: Implement call back edit flow
    _showComingSoonDialog(context, 'Call Back Edit');
  }

  void _showDefaultEditDialog(ActivityModel activity, BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Task'),
        content: Text(
            'Edit functionality for ${activity.callType} is not yet implemented.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showComingSoonDialog(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Coming Soon'),
        content: Text('$feature functionality will be implemented soon.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
