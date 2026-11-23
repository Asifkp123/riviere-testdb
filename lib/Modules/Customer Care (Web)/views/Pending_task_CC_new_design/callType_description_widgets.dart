// import 'package:flutter/material.dart';
// import 'package:riviere/Constants/myColors.dart';
//
// import '../../modalClass/activityModel.dart';
//
// class PendingTaskCallTypeDescription extends StatelessWidget {
//   const PendingTaskCallTypeDescription({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//
//
//
//     return Scaffold(
//
//       body: Container(
//         width: screenWidth,
//         height: screenHeight,
//         color: clF2F2F2,
//
//         child: Padding(
//           padding: const EdgeInsets.only(left: 8.0, right: 8, top: 8),
//           child: Row(
//             children: [
//               Container(
//                 width: 90,
//                 height: screenWidth,
//                 color: clFFFFFF,
//               ),
//               SizedBox(width: 12,),
//               Container(
//                 width: screenWidth/4,
//                 height: screenHeight,
//                 color: clFFFFFF,
//                 padding: EdgeInsets.only(bottom: 9),
//               ),
//               SizedBox(width: 12,),
//               Expanded(
//                   child: Container(
//                     color: clFFFFFF,
//                   ))
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/utils/extention.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../Customer App/Customer Controller/CustomerApp Controller.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart'
    show CustomerCareWebMainProvider;
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/pendingTaskProviderNew.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Widgets/appbarWidget/navigation_row_widget.dart';
import '../../modalClass/activityModel.dart';
import '../ExistingCustomer_Details.dart';

class PendingTaskCallTypeDescription extends StatelessWidget {
  const PendingTaskCallTypeDescription({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Consumer<PendingTaskProviderNew>(
        builder: (context50, taskProvider, child) {
      return SingleChildScrollView(
        child: Container(
          width: screenWidth / 1.08,
          height: screenHeight,
          color: clF2F2F2,
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0, right: 8, top: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// LEFT PANEL - List of tasks
                Expanded(
                  flex: 1,
                  child: Consumer<PendingTaskProviderNew>(
                    builder: (context1, val, child) {
                      return Consumer<PendingTasksProvider>(
                          builder: (context, pendingTasksProvider, child) {
                        // Show loading state
                        if (pendingTasksProvider.isLoadingFetchpendingTask) {
                          return const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircularProgressIndicator(),
                                SizedBox(height: 16),
                                Text(
                                  'Loading tasks...',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        // Show empty state
                        if (pendingTasksProvider.pendingTaskList.isEmpty) {
                          return const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.inbox_outlined,
                                    size: 64, color: Colors.grey),
                                SizedBox(height: 16),
                                Text(
                                  'No pending tasks available',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                              return ListView.builder(
                                itemCount: pendingTasksProvider.pendingTaskList.length,
                                itemBuilder: (context, index) {
                                  // Get the actual pending tasks from the PendingTasksProvider
                                  final task = pendingTasksProvider.pendingTaskList[index];
                                  final isSelected = index == val.selectedTaskIndex;
print( task.selectedChannel);
print(" task.selectedChannel");
                                  return InkWell(
                                    onTap: () {
                                      val.selectTask(index);
                                    },
                                    child: Container(
                                      height: 160,
                                    decoration: BoxDecoration(
                                        color: isSelected ? stockblue : clFFFFFF,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                            color: isSelected ? blue008E : clFFFFFF)
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14, horizontal: 10),
                                    margin: const EdgeInsets.only(bottom: 10,),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                              Text(
                                                (task.customerMessage.isNotEmpty == true)
                                                    ? task.customerMessage
                                                    : "No message available",
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 2,
                                              style: GoogleFonts.poppins(
                                                color: Colors.black,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 15,

                                              ),
                                            ),
                                        //   ],
                                          // ),
                                        const SizedBox(height: 6),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .start,
                                                      children: [
                                                        Text("#${index+1}",
                                                          style: GoogleFonts.poppins(
                                                            color: black5454,
                                                            fontWeight: FontWeight
                                                                .w400,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                        const SizedBox(width: 10),
                                                        Icon(Icons.inventory_2_outlined,size: 12,color: Colors.grey[600],),
                                                        const SizedBox(width: 5),
                                                        SizedBox(
                                                          width: 90,
                                                          child: Text(
                                                            overflow: TextOverflow.ellipsis,
                                                            task.orderNumber,
                                                            style: GoogleFonts.poppins(
                                                              color: Colors.grey[600],
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        ),

                                                        const SizedBox(width: 15),
                                                        SizedBox(
                                                          // width: callTypeWidth,
                                                          child: ColorFiltered(
                                                            colorFilter: ColorFilter.mode(
                                                              Colors.grey[600]!,
                                                              BlendMode.srcIn,
                                                            ),
                                                            child: SizedBox(
                                                              // width: 21,
                                                              // height: 21,
                                                              child: Image.asset(
                                                                taskProvider.getDisplayCallTypeIcons(task.callType),
                                                                width: 16,
                                                                height: 16,
                                                                color: Colors.grey[600],
                                                                // width: 24,
                                                                // height: 24,
                                                                errorBuilder: (context, error, stackTrace) {
                                                                  // Fallback to text if image fails to load
                                                                  return SizedBox(
                                                                    width: 16,
                                                                    child: Text(
                                                                      taskProvider.getDisplayCallType(task.callType),
                                                                      style: GoogleFonts.poppins(
                                                                        color: Colors.grey[600],
                                                                        fontWeight: FontWeight.w400,
                                                                        fontSize: 12,
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(width: 30),
                                                        Image.asset(
                                                          _getChannelIcon(task.selectedChannel),
                                                          width: 16,
                                                          height: 16,
                                                          color: Colors.grey[600],
                                                        ),
                                                      ],
                                                    ),
                                                    // const SizedBox(width: 55),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    // const Icon(
                                                    //     Icons.calendar_month,
                                                    //     color: black5454,
                                                    //     size: 14),
                                                    Expanded(
                                                      child: Row(
                                                        children: [
                                                          SvgPicture.asset('assets/web/icons/calendarIcon.svg',width: 15,),
                                                          const SizedBox(width: 4),
                                                          Expanded(
                                                            child: Text(
                                                              _formatTaskDateOnly(task),
                                                              overflow: TextOverflow.ellipsis,
                                                              style: GoogleFonts.poppins(
                                                                color: black5454,
                                                                fontWeight: FontWeight.w400,
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Row(
                                                      children: [
                                                        SvgPicture.asset('assets/web/icons/timeHalfPassIcon.svg',width: 15,),
                                                        const SizedBox(width: 4),
                                                        Text(
                                                          _formatTaskTimeOnly(task, taskProvider.selectedCategory),
                                                          style: GoogleFonts.poppins(
                                                            color: black5454,
                                                            fontWeight: FontWeight.w400,
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ],
                                                    ),

                                                    ],
                                                  ),

                                                  sizedBoxHT10,
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      // Status Button
                                                      GestureDetector(
                                                        onTap: () {
                                                          print("Status button tapped for task: ${task.id}");
                                                        },
                                                        child: taskProvider.buildStatusChangeDialog(
                                                            task.calledStatus,
                                                            task.id,
                                                            task.callType,
                                                            context,
                                                            task
                                                        ),
                                                      ),

                                                      // const SizedBox(width: 80),

                                                      // Edit Button
                                                      task.calledStatus !="Completed"?
                                                      GestureDetector(
                                                        onTap: () {},
                                                        child: taskProvider.buildEditButton(task,true, context),
                                                      ):const SizedBox(),

                                                    ],
                                                  ),

                                                ],
                                              ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            });
                      },
                    ),
                  ),
                  const SizedBox(width: 12,),
                  /// RIGHT PANEL - Task details
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 55,
                          child: NavigationRowWidget(
                            backgroundColor: Colors.white,
                            selectedItemColor: Colors.white,
                            unselectedItemColor: Colors.white70,
                            textColor: Colors.white,
                            brandName: "Rivière",
                            selectedPage: "Pending Task",
                            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 5),
                            brandSpacing: 50,
                            from: "Table",
                          ),
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Colors.grey, width: 0.2),
                            ),
                          ),),
                        Consumer<PendingTaskProviderNew>(
                          builder: (context11, val, child) {
                            return Container(
                              height: screenHeight/1.1,

                              color: clFFFFFF,
                              padding: const EdgeInsets.only(top: 10, left: 12),
                              child: Consumer<PendingTasksProvider>(
                                builder: (context1, pendingTasksProvider, child) {
                                  // Check if we have tasks and valid selection
                                  if (pendingTasksProvider.pendingTaskList.isEmpty) {
                                    return const Center(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.info_outline, size: 64, color: Colors.grey),
                                          SizedBox(height: 16),
                                          Text(
                                            'No tasks to display',
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.grey,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }

                                if (val.selectedTaskIndex < 0 ||
                                    val.selectedTaskIndex >=
                                        pendingTasksProvider
                                            .pendingTaskList.length) {
                                  return const Center(
                                    child: Text(
                                      "Select a task to view details",
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  );
                                }

                                final selectedTask = pendingTasksProvider
                                    .pendingTaskList[val.selectedTaskIndex];
                                // print("pendingTasksProvider.pendingTaskList[val.selectedTaskIndex]");
                                // print(pendingTasksProvider.pendingTaskList[val.selectedTaskIndex].callType);
                                //
                                // print("pendingTasksProvider.pendingTaskList[val.selectedTaskIndex]");
                                return SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Customer Message Section

                                      // pendingTasksProvider.pendingTaskList[val.selectedTaskIndex].callType == 'NEW_CONNECTION'?const SizedBox():
                                      _buildCustomerMessageCard(
                                          selectedTask, context),
                                      const SizedBox(height: 10),
                                      // Phone Order Details Section
                                      selectedTask.callType != 'NEW CUSTOMER' &&
                                              selectedTask.callType != 'EXISTING CUSTOMER'
                                          ? _buildPhoneOrderDetailsCard(
                                              selectedTask, context)
                                          : const SizedBox(),
                                      selectedTask.callType != 'NEW CUSTOMER' &&
                                              selectedTask.callType != 'EXISTING CUSTOMER'
                                          ? const SizedBox(height: 16)
                                          : const SizedBox(),
                                      // Customer Details Section
                                      _buildCustomerDetailsCard(
                                          selectedTask, context),
                                    ],
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  String _getChannelIcon(String channel) {
    print(channel);
    print("channelchannel");
    switch (channel.toLowerCase()) {
      case 'call':
        return 'assets/web/call_icon_customer_care.png';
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

  Widget _buildCustomerMessageCard(ActivityModel task, BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Consumer<PendingTaskProviderNew>(
                builder: (context, taskProvider, child) {
                  return Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: taskProvider
                            .getColorForCallType(task.callType, task)
                            .withOpacity(0.1),
                        // borderRadius: BorderRadius.circular(8),
                        shape: BoxShape.circle),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        taskProvider.getColorForCallType(
                          task.callType,
                          task,
                        ),
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        taskProvider.getIconForCallType(task.callType, task),
                        width: 24,
                        height: 24,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.help_outline,
                            color: taskProvider.getColorForCallType(
                                task.callType, task),
                            size: 20,
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Customer Message',
                                style: GoogleFonts.poppins(
                                  color: black5454,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            (task.customerMessage.isNotEmpty == true) ? task.customerMessage : "No message available",
                            style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    // Expanded(
                    //   flex: 1,
                    //
                    //   child: Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       Text(
                    //         'Channel',
                    //         style: GoogleFonts.poppins(
                    //           color:black5454,
                    //           fontWeight: FontWeight.w400,
                    //           fontSize: 14,
                    //         ),
                    //       ),
                    //       const SizedBox(height: 8),
                    //       Text(
                    //         (task.selectedChannel?.isNotEmpty == true) ? task.selectedChannel! : "N/A",
                    //         style: GoogleFonts.poppins(
                    //           color:black1111,
                    //           fontWeight: FontWeight.w500,
                    //           fontSize: 14,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    Consumer4<
                            CustomerCareWebMainProvider,
                            SalesExecutiveProvider,
                            CustomerDetailsProvider,
                            ActivityLogsProvider>(
                        builder: (context, carePro, salesProvider, customerPro,
                            activityLogPro, child) {
                      return task.callType == "NEW CUSTOMER"
                          ? const SizedBox()
                          : InkWell(
                              onTap: () {
                                handleSearch(
                                    context,
                                    task.callType == "NEW_CONNECTION"
                                        ? task.addedCustomerID
                                        : task.customerId,
                                    carePro,
                                    activityLogPro,
                                    customerPro,
                                    salesProvider);
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Channel :",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black54,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      task.selectedChannel ?? "N/A",
                                      style: GoogleFonts.poppins(
                                        color: Colors.black54,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2.0),
                                      child: Image.asset(
                                        'assets/web/icons/1Person.png',
                                        width: 14,
                                        height: 14,
                                        color: const Color(0xff008ED0),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      "Customer Master",
                                      style: GoogleFonts.poppins(
                                        color: const Color(0xff008ED0),
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const Padding(
                                        padding: EdgeInsets.only(top: 2.0),
                                        child: Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          size: 16,
                                          color: Color(0xff008ED0),
                                        )),
                                  ],
                                ),
                              ),
                            );
                    }),

                    const SizedBox(),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildPhoneOrderDetailsCard(ActivityModel task, BuildContext context) {
    print(task.callType.toUpperCase());
    print(task.phoneOrderDeliveryStatus.toUpperCase());
    print("task.callType.toUpperCase(),,,,,,,,,,,,,,,");
    // Determine the appropriate title based on call type
    String title = _getOrderDetailsTitle(task.callType);
    bool isCancelledOrder = (task.callType.toUpperCase() == 'PHONEORDER' &&
            task.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED') ||
        task.callType.toUpperCase() == 'CANCELLED' ||
        task.callType.toUpperCase() == 'CANCELLED_ORDER' ||
        task.callType.toUpperCase() == 'CANCELLED ORDERS' ||
        task.callType.toUpperCase() == 'CANCELLED_ORDERS' ||
        task.cancelledOrderStatus.toUpperCase() == 'CANCELLED' ||
        task.calledStatus.toUpperCase() == 'CANCELLED';

    bool isRescheduledOrder = task.callType.toUpperCase() == 'PHONEORDER' &&
        task.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED';

    return Container(
      padding: const EdgeInsets.only(bottom: 15),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isRescheduledOrder
                ? "Rescheduled Order Details"
                : (isCancelledOrder ? "Cancelled Order Details" : title),
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 16),

          // Handle different call types with different layouts
          if (task.callType.toUpperCase() == 'TICKET')
            _buildTicketDetailsLayout(task, context)
          else if (task.callType.toUpperCase() == 'SERVICE_REQUEST')
            _buildServiceRequestDetailsLayout(task, context)
          else if (task.callType.toUpperCase() == 'SHIFT_LOCATION')
            _buildShiftLocationDetailsLayout(task, context)
          else if (task.callType.toUpperCase() == 'PRODUCT RETURN')
            _buildReturnProductDetailsLayout(task, context)
          else if (task.callType.toUpperCase() == 'NEW_CONNECTION')
            _buildNewConnectionDetailsLayout(task, context)
          else if (task.callType.toUpperCase() == 'NEW CUSTOMER')
            const SizedBox(height: 0)
          else if (task.callType.toUpperCase() == 'OTHERCALL')
            _buildOtherCallDetailsLayout(task, context)
          else if (task.callType.toUpperCase() == 'CALL_BACK')
            _buildCallBackDetailsLayout(task, context)
          else if (task.callType.toUpperCase() == 'MARK VACATION' ||
              task.callType.toUpperCase() == 'ON VACATION' ||
              task.callType.toUpperCase() == 'VACATION')
            _buildOnVacationLayout(task, context)
          else if (isCancelledOrder)
            _buildCancelledOrderDetailsLayout(task, context)
          else if (isRescheduledOrder)
            _buildRescheduledOrderDetailsLayout(task, context)
          else
            _buildOrderDetailsLayout(task, context),
        ],
      ),
    );
  }

  Widget _buildTicketDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ticket-specific details
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Complaint Category', _getSafeString(task.mainIssue))),
            Expanded(
                child: _buildDetailItem(
                    'Quality Type', _getSafeString(task.subIssue))),
            Expanded(
                child: _buildDetailItem(
                    'Water quality issue',
                    task.complaintBrief.isNotEmpty
                        ? task.complaintBrief.split(' ').first
                        : _getSafeString(task.subDetailIssue))),
            Expanded(
              child: task.photo != null
                  ? InkWell(
                      onTap: () =>
                          _showImageViewer(context, task.photo!, task.id),
                      child: Container(
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            color: Color(0xffDBF3FF)),
                        width: 151,
                        height: 41,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/web/icons/blueImageIcon.svg',
                              width: 19,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'View Image',
                              style: GoogleFonts.poppins(
                                color: const Color(0xff2C3F9D),
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : _buildDetailItem('Image', 'No image'),
            ),
            const SizedBox(width: 16),
            Expanded(child: _buildAssignedToSection(task)),
          ],
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Booking Agent', _getAgentName(task))),
            Expanded(
                child: _buildDetailItem(
                    'Booking Date', getBookingDateTime(task))),
            Expanded(
                child: _buildDetailItem(
                    'Effective date', getEffectiveDateTime(task))),
            Expanded(
                child: _buildDetailItem(
                    'Booking Time', _getBookingTime(task))),
            Expanded(
                child: _buildDetailItem(
                    'Order Number', _getSafeString(task.orderNumber))),
            Expanded(
                child: _buildDetailItem(
                    'Attending by', _getSafeString(task.attentingBy))),
          ],
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                  'Rescheduled Date',
                  _formatDateStringToWords(task.rescheduledDate),
                )),
            Expanded(
                child: _buildDetailItem(
                  'Rescheduled reason',
                  _getSafeString(task.rescheduledReason),
                )),
            if (task.rescheduledByName.isNotEmpty && task.rescheduledByName != "-")
              Expanded(
                  child: _buildDetailItem(
                    'Rescheduled by',
                    task.rescheduledByName,
                  )),
            if (task.acknowledgedAt.isNotEmpty &&
                task.acknowledgedAt != '-' &&
                task.acknowledgedAt != 'null')
              Expanded(
                child: _buildDetailItem(
                  task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                      ? 'Rejected Date'
                      : 'Accepted Date',
                  _formatActivityDateTime(task.acknowledgedAt),
                ),
              ),
            Expanded(
                child: _buildDetailItem(
                    'Completed by', _getSafeString(task.completedBy))),
            if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
              Expanded(
                  child: _buildDetailItem(
                      'Completion Remark', task.customerCareCompletionRemark)),
          ],
        ),
        const SizedBox(height: 16),

        // Complaint Brief section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Complaint Brief',
              style: GoogleFonts.poppins(
                color: black5454,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              task.complaintBrief.isNotEmpty
                  ? task.complaintBrief
                  : 'No complaint brief available',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceRequestDetailsLayout(
      ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Complaint Category', _getSafeString(task.mainIssue))),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailItem('Booking Agent', _getAgentName(task)),
                  const SizedBox(height: 8),
                  _buildDetailItem('Booking Date', getBookingDateTime(task)),
                  const SizedBox(height: 8),
                  _buildDetailItem('Effective date', getEffectiveDateTime(task)),
                  const SizedBox(height: 8),
                  _buildDetailItem(
                      'Rescheduled Date',
                      _formatDateStringToWords(task.rescheduledDate)),
                  const SizedBox(height: 8),
                  _buildDetailItem(
                      'Rescheduled reason',
                      _getSafeString(task.rescheduledReason)),
                ],
              ),
            ),
            Expanded(child: _buildAssignedToSection(task)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailItem(
                      task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                          ? 'Rejected Date & Time'
                          : 'Accepted Date & Time',
                      _formatActivityDateTime(task.acknowledgedAt)),
                  const SizedBox(height: 8),
                  _buildDetailItem(
                      'Accepted Staff',
                      task.acknowledgedBy.isEmpty || task.acknowledgedBy == "-"
                          ? "-"
                          : task.acknowledgedBy),
                  const SizedBox(height: 8),
                  _buildDetailItem(
                      'Accepted Status',
                      task.acknowledgmentStatus.isEmpty
                          ? "-"
                          : task.acknowledgmentStatus),
                ],
              ),
            ),
            Expanded(
              child: task.photo != null
                  ? InkWell(
                      onTap: () {
                        try {
                          _showImageViewer(context, task.photo!, task.id);
                        } catch (e) {
                          print('Error showing image viewer: $e');
                        }
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            color: Color(0xffDBF3FF)),
                        width: 151,
                        height: 41,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/web/icons/blueImageIcon.svg',
                              width: 19,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'View Image',
                              style: GoogleFonts.poppins(
                                color: const Color(0xff2C3F9D),
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : _buildDetailItem('Image', 'No image'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildDetailItem(
                  'Order Number', _getSafeString(task.orderNumber)),
            ),
            Expanded(
              child: _buildDetailItem(
                  'Attending by', _getSafeString(task.attentingBy)),
            ),
            Expanded(
              child: _buildDetailItem(
                  'Completed by', _getSafeString(task.completedBy)),
            ),
            if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
              Expanded(
                child: _buildDetailItem(
                    'Completion Remark', task.customerCareCompletionRemark),
              ),
          ],
        ),
        const SizedBox(height: 16),
        // Complaint Brief section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Complaint Brief',
              style: GoogleFonts.poppins(
                color: black5454,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              task.complaintBrief.isNotEmpty
                  ? task.complaintBrief
                  : 'No complaint brief available',
              style: GoogleFonts.poppins(
                color: cl000000,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildShiftLocationDetailsLayout(
      ActivityModel task, BuildContext context) {
    String deliveryDayText = "-";
    if (task.shiftingDelivery != null && task.shiftingDelivery!.isNotEmpty) {
      deliveryDayText = task.shiftingDelivery!.join(', ');
    } else if (task.deliveryDays.isNotEmpty) {
      deliveryDayText = task.deliveryDays.join(', ');
    } else if (task.deliveryDay.isNotEmpty) {
      deliveryDayText = task.deliveryDay.join(', ');
    }

    String shiftDateText = task.shiftedDate.isNotEmpty && task.shiftedDate != "-"
        ? _formatDateStringToWords(task.shiftedDate)
        : (task.effectiveDate.year != 1970
            ? DateFormat('dd MMMM yyyy').format(task.effectiveDate)
            : "-");

    String buildingLocationText = task.shiftingLocation.isNotEmpty &&
            task.shiftingLocation != "No Location selected" &&
            task.shiftingLocation != "-"
        ? task.shiftingLocation
        : (task.buildingLocation.isNotEmpty && task.buildingLocation != "-"
            ? task.buildingLocation
            : "-");

    String shiftedLocationText =
        task.shiftedLocation.isNotEmpty && task.shiftedLocation != "-"
            ? task.shiftedLocation
            : "-";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Shifting Location Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Region, Route, Building Location, Shifted Location, Building Name
            Row(
              children: [
                Expanded(
                    child: _buildDetailItem(
                        'Region', _getSafeString(task.shiftedRegion))),
                Expanded(
                    child: _buildDetailItem(
                        'Route', _getSafeString(task.shiftedRoute))),
                Expanded(
                    child: _buildDetailItem(
                        'Building Location', buildingLocationText,
                        isClickable: true)),
                Expanded(
                    child: _buildDetailItem(
                        'Shifted Location', shiftedLocationText,
                        isClickable: true)),
                Expanded(
                    child: _buildDetailItem('Building Name',
                        _getSafeString(task.shiftedBuildingName))),
              ],
            ),
            const SizedBox(height: 16),

            // Row 2: Building Number, Floor Number, Room Number, Street Name, Landmark
            Row(
              children: [
                Expanded(
                    child: _buildDetailItem(
                        'Building Number',
                        _getSafeString(task.shiftedBuildingNumber))),
                Expanded(
                    child: _buildDetailItem(
                        'Floor Number', _getSafeString(task.shiftedFloor))),
                Expanded(
                    child: _buildDetailItem(
                        'Room Number', _getSafeString(task.shiftedRoomNo))),
                Expanded(
                    child: _buildDetailItem(
                        'Street Name', _getSafeString(task.shiftedStreet))),
                Expanded(
                    child: _buildDetailItem(
                        'Landmark', _getSafeString(task.shiftedLandmark))),
              ],
            ),
            const SizedBox(height: 16),

            // Row 3: Delivery Day, Shifting Date, Bottles Carried, Bottles needed
            Row(
              children: [
                Expanded(
                    child: _buildDetailItem('Delivery Day', deliveryDayText)),
                Expanded(
                    child: _buildDetailItem('Shifting Date', shiftDateText)),
                Expanded(
                    child: _buildDetailItem('Bottles Carried During Shift',
                        _getSafeString(task.dsrShift))),
                Expanded(
                    child: _buildDetailItem(
                        'Bottle needed in new location',
                        _getSafeString(task.requiredBottles.toString()))),
              ],
            ),
            const SizedBox(height: 16),

            // Row 4: Booking Agent, Booking Date, Effective date, Assigned To, Sales Manager
            Row(
              children: [
                Expanded(
                    child: _buildDetailItem('Booking Agent', _getAgentName(task))),
                Expanded(
                    child: _buildDetailItem(
                        'Booking Date', getBookingDateTime(task))),
                Expanded(
                    child: _buildDetailItem(
                        'Effective date', getEffectiveDateTime(task))),
                Expanded(child: _buildAssignedToSection(task)),
                Expanded(
                    child: _buildDetailItem(
                        'Sales Manager',
                        task.assignedStaffName.isNotEmpty
                            ? task.assignedStaffName.join(', ')
                            : '-')),
              ],
            ),
            const SizedBox(height: 16),

            // Row 5: Rescheduled Date, Rescheduled Reason, Accepted Date, Completed By, Order Number
            Row(
              children: [
                Expanded(
                    child: _buildDetailItem(
                      'Rescheduled Date',
                      _formatDateStringToWords(task.rescheduledDate),
                    )),
                Expanded(
                    child: _buildDetailItem(
                      'Rescheduled reason',
                      _getSafeString(task.rescheduledReason),
                    )),
                if (task.acknowledgedAt.isNotEmpty &&
                    task.acknowledgedAt != '-' &&
                    task.acknowledgedAt != 'null')
                  Expanded(
                    child: _buildDetailItem(
                      task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                          ? 'Rejected Date'
                          : 'Accepted Date',
                      _formatActivityDateTime(task.acknowledgedAt),
                    ),
                  )
                else
                  const Expanded(child: SizedBox()),
                Expanded(
                    child: _buildDetailItem(
                        'Completed by', _getSafeString(task.completedBy))),
                Expanded(
                    child: _buildDetailItem(
                        'Order Number', _getSafeString(task.orderNumber))),
              ],
            ),
            const SizedBox(height: 16),

            // Row 6: Attending by, Completion Remark
            Row(
              children: [
                Expanded(
                    child: _buildDetailItem(
                        'Attending by', _getSafeString(task.attentingBy))),
                if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
                  Expanded(
                      child: _buildDetailItem(
                          'Completion Remark', task.customerCareCompletionRemark))
                else
                  const Expanded(child: SizedBox()),
                const Expanded(child: SizedBox()),
                const Expanded(child: SizedBox()),
              ],
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Products Section for SHIFT_LOCATION
        if (task.orderedProductsList != null &&
            task.orderedProductsList!.isNotEmpty) ...[
          Text(
            'Ordered Products',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Products',
                      style: GoogleFonts.poppins(
                        color: black5454,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      'Quantity',
                      style: GoogleFonts.poppins(
                        color: black5454,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ..._buildOrderedProductsRows(task.orderedProductsList!),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildReturnProductDetailsLayout(
      ActivityModel task, BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(color: Colors.grey, width: 0.2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Products',
                      style: GoogleFonts.poppins(
                        color: black5454,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      'Quantity',
                      style: GoogleFonts.poppins(
                        color: black5454,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                // Display return product data
                ..._buildReturnProductRows(task),
              ],
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildDetailItem('Return Date', _getReturnDate(task)),
                    const SizedBox(width: 30),
                    _buildDetailItem('Booking Agent', _getAgentName(task)),
                    const SizedBox(width: 30),
                    _buildDetailItem(
                        'Booking Date', getBookingDateTime(task)),
                    const SizedBox(width: 30),
                    _buildDetailItem(
                        'Effective date', getEffectiveDateTime(task)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildDetailItem(
                      'Rescheduled Date',
                      _formatDateStringToWords(task.rescheduledDate),
                    ),
                    const SizedBox(width: 30),
                    _buildDetailItem(
                      'Rescheduled reason',
                      _getSafeString(task.rescheduledReason),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildAssignedToSection(task),
                if (task.acknowledgedAt.isNotEmpty &&
                    task.acknowledgedAt != '-' &&
                    task.acknowledgedAt != 'null') ...[
                  const SizedBox(height: 16),
                  _buildDetailItem(
                    task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                        ? 'Rejected Date'
                        : 'Accepted Date',
                    _formatActivityDateTime(task.acknowledgedAt),
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildDetailItem(
                        'Order Number', _getSafeString(task.orderNumber)),
                    const SizedBox(width: 30),
                    _buildDetailItem(
                        'Attending by', _getSafeString(task.attentingBy)),
                    const SizedBox(width: 30),
                    _buildDetailItem(
                        'Completed by', _getSafeString(task.completedBy)),
                  ],
                ),
                if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-") ...[
                  const SizedBox(height: 16),
                  _buildDetailItem('Completion Remark', task.customerCareCompletionRemark),
                ],
                const SizedBox(height: 16),
                // View Image button
                task.photo != null
                    ? InkWell(
                        onTap: () {
                          try {
                            _showImageViewer(context, task.photo!, task.id);
                          } catch (e) {
                            print('Error showing image viewer: $e');
                          }
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                              color: Color(0xffDBF3FF)),
                          width: 151,
                          height: 41,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/web/icons/blueImageIcon.svg',
                                width: 19,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'View Image',
                                style: GoogleFonts.poppins(
                                  color: const Color(0xff2C3F9D),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : _buildDetailItem('Image', 'No image'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildReturnProductRows(ActivityModel task) {
    List<Widget> rows = [];

    try {
      if (task.productReturnData != null) {
        final fiveGallonData = task.productReturnData!['fiveGallonBottle'];
        if (fiveGallonData != null && fiveGallonData is Map) {
          final returnQuantity = fiveGallonData['return'];
          if (returnQuantity != null && returnQuantity > 0) {
            rows.add(_buildOrderRow(
                'Five Gallon Bottle', returnQuantity.toString()));
          } else {
            final quantity = fiveGallonData['quantity'];
            if (quantity != null && quantity > 0) {
              rows.add(
                  _buildOrderRow('Five Gallon Bottle', quantity.toString()));
            }
          }
        }

        final products = task.productReturnData!['products'];
        if (products != null && products is Map) {
          products.forEach((productName, productData) {
            if (productData is Map) {
              final returnQuantity = productData['return'];
              if (returnQuantity != null && returnQuantity > 0) {
                rows.add(_buildOrderRow(
                  productName.toString(),
                  returnQuantity.toString(),
                ));
              } else {
                final quantity = productData['quantity'];
                if (quantity != null && quantity > 0) {
                  rows.add(_buildOrderRow(
                    productName.toString(),
                    quantity.toString(),
                  ));
                }
              }
            }
          });
        }
      } else {
        if (task.fiveGallon.isNotEmpty && task.fiveGallon != '0') {
          rows.add(_buildOrderRow('Five Gallon Bottle', task.fiveGallon));
        }
        if (task.minidispenser.isNotEmpty && task.minidispenser != '0') {
          rows.add(_buildOrderRow('Mini Dispenser', task.minidispenser));
        }
        if (task.bottleRack.isNotEmpty && task.bottleRack != '0') {
          rows.add(_buildOrderRow('Bottle Rack', task.bottleRack));
        }
        if (task.hotcoolDispenser.isNotEmpty && task.hotcoolDispenser != '0') {
          rows.add(
              _buildOrderRow('Hot & Cool Dispenser', task.hotcoolDispenser));
        }
      }
    } catch (e) {
      print('Error building return product rows: $e');
      rows.add(_buildOrderRow('Error loading products', 'N/A'));
    }

    if (rows.isEmpty) {
      rows.add(_buildOrderRow('No products to return', 'N/A'));
    }

    return rows;
  }

  String _getReturnDate(ActivityModel task) {
    try {
      if (task.returnDate != null) {
        return DateFormat('dd MMMM yyyy').format(task.returnDate!);
      }
    } catch (e) {
      print('Error getting return date: $e');
    }
    return 'Not specified';
  }


  Widget _buildOnVacationLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Vacation Start Date', _formatDateStringToWords(task.vacationFromDate))),
            Expanded(
                child: _buildDetailItem(
                    'Vacation End Date', _formatDateStringToWords(task.vacationToDate))),
            Expanded(
                child: _buildDetailItem(
                    'Next Delivery Date', _formatDateStringToWords(task.customerNextDeliveryDate))),
            Expanded(
                child: _buildDetailItem(
                    'Effective date', getEffectiveDateTime(task))),
            Expanded(child: _buildDetailItem('Booking Agent', _getAgentName(task))),
            Expanded(child: _buildDetailItem('Booking Date', getBookingDateTime(task))),
          ],
        ),
      ],
    );
  }

  Widget _buildOrderDetailsLayout(ActivityModel task, BuildContext context) {
    return _buildComprehensivePhoneOrderLayout(task, context);
  }

  Widget _buildRescheduledOrderDetailsLayout(
      ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildComprehensivePhoneOrderLayout(task, context),
        const SizedBox(height: 20),
        // Dedicated Reschedule Reason Banner
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xffFFF8E1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xffFFE082)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reschedule Details',
                style: GoogleFonts.poppins(
                  color: const Color(0xffB78103),
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                task.rescheduledReason.isNotEmpty && task.rescheduledReason != "-"
                    ? task.rescheduledReason
                    : (task.customerMessage.isNotEmpty == true
                        ? task.customerMessage
                        : 'No reschedule reason provided'),
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w400,
                  fontSize: 13,
                ),
              ),
              if (task.phoneOrderRescheduledDate.isNotEmpty && task.phoneOrderRescheduledDate != "-") ...[
                const SizedBox(height: 6),
                Text(
                  'Order rescheduled to ${_formatDateStringToWords(task.phoneOrderRescheduledDate)}',
                  style: GoogleFonts.poppins(
                    color: const Color(0xffB78103),
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ],
              if (task.rescheduledByName.isNotEmpty && task.rescheduledByName != "-") ...[
                const SizedBox(height: 4),
                Text(
                  'Rescheduled By: ${task.rescheduledByName}',
                  style: GoogleFonts.poppins(
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCancelledOrderDetailsLayout(
      ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildComprehensivePhoneOrderLayout(task, context),
        const SizedBox(height: 20),
        // Dedicated Cancel Reason Banner
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
         
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xffFFEBEE),),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Cancellation Details',
                style: GoogleFonts.poppins(
                  color: const Color(0xffC62828),
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                task.cancellationReason.isNotEmpty && task.cancellationReason != "-"
                    ? task.cancellationReason
                    : 'No cancellation reason provided',
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w400,
                  fontSize: 13,
                ),
              ),
              if (task.cancelledByName.isNotEmpty && task.cancelledByName != "-") ...[
                const SizedBox(height: 4),
                Text(
                  'Cancelled By: ${task.cancelledByName}',
                  style: GoogleFonts.poppins(
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildComprehensivePhoneOrderLayout(
      ActivityModel task, BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Half: Ordered Products & Delivered Products
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Products List
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.only(right: 16),
                      decoration: const BoxDecoration(
                        border: Border(
                          right: BorderSide(color: Colors.grey, width: 0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Products',
                            style: GoogleFonts.poppins(
                              color: black5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ..._buildProductNamesOnly(task),
                        ],
                      ),
                    ),
                  ),

                  // Quantities List
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: const BoxDecoration(
                        border: Border(
                          right: BorderSide(color: Colors.grey, width: 0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quantity',
                            style: GoogleFonts.poppins(
                              color: black5454,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ..._buildProductQuantitiesOnly(task),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Delivered Products Section (from BillModel via fetchBillsByPhoneOrderId)
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, carePro, _) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    final targetPhoneOrderId =
                        task.phoneOrderId.isNotEmpty && task.phoneOrderId != '-'
                            ? task.phoneOrderId
                            : task.id;
                    if (carePro.lastFetchedBillPhoneOrderId != targetPhoneOrderId &&
                        !carePro.isBillsLoading) {
                      carePro.fetchBillsByPhoneOrderId(targetPhoneOrderId);
                    }
                  });

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Delivered Products',
                        style: GoogleFonts.poppins(
                          color: black1111,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (carePro.isBillsLoading)
                        const Center(
                          child: SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      else
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Delivered Product Names
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.only(right: 16),
                                decoration: const BoxDecoration(
                                  border: Border(
                                    right: BorderSide(
                                        color: Colors.grey, width: 0.2),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Products',
                                      style: GoogleFonts.poppins(
                                        color: black5454,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    ..._buildDeliveredProductNames(carePro),
                                  ],
                                ),
                              ),
                            ),

                            // Delivered Product Quantities
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16),
                                decoration: const BoxDecoration(
                                  border: Border(
                                    right: BorderSide(
                                        color: Colors.grey, width: 0.2),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Quantity',
                                      style: GoogleFonts.poppins(
                                        color: black5454,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    ..._buildDeliveredProductQuantities(carePro),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),

        // Right Half: Delivery, Scheduling & Payment Details
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Column 1: Delivery & Booking Information
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(color: Colors.grey, width: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDeliveredAndExpectedSection(task),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Urgent Order', _getUrgentOrderStatus(task)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Booking Agent', _getAgentName(task)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Booking Date', getBookingDateTime(task)),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Rescheduled Date',
                          _formatDateStringToWords(
                              task.phoneOrderRescheduledDate.isNotEmpty &&
                                      task.phoneOrderRescheduledDate != "-"
                                  ? task.phoneOrderRescheduledDate
                                  : task.rescheduledDate)),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Rescheduled reason',
                          _getSafeString(task.rescheduledReason)),
                      if (task.rescheduledByName.isNotEmpty && task.rescheduledByName != "-") ...[
                        const SizedBox(height: 16),
                        _buildDetailItem(
                            'Rescheduled by', task.rescheduledByName),
                      ],
                      const SizedBox(height: 16),
                      _buildCancelledDateTimeItem(task),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Attending by', _getSafeString(task.attentingBy)),
                    ],
                  ),
                ),
              ),

              // Column 2: Payment, Status & Assignment Information
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(left: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem(
                          'Effective date',
                          getEffectiveDateTime(task)),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Accepted by',
                          task.acknowledgedBy.isEmpty || task.acknowledgedBy == "-"
                              ? "-"
                              : task.acknowledgedBy),
                      if (task.acknowledgedAt.isNotEmpty &&
                          task.acknowledgedAt != '-' &&
                          task.acknowledgedAt != 'null') ...[
                        const SizedBox(height: 16),
                        _buildDetailItem(
                          task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                              ? 'Rejected Date'
                              : 'Accepted Date',
                          _formatActivityDateTime(task.acknowledgedAt),
                        ),
                      ],
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Payment Type', _getPaymentType(task)),
                      if ((_getPaymentType(task).trim().toUpperCase() == 'BANK TRANSFER' ||
                              _getPaymentType(task).trim().toUpperCase() == 'PAYMENT LINK' ||
                              task.paymentType.trim().toUpperCase() == 'BANK TRANSFER' ||
                              task.paymentType.trim().toUpperCase() == 'PAYMENT LINK') &&
                          task.referenceCode.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        _buildDetailItem('Reference Code', task.referenceCode),
                      ],
                      const SizedBox(height: 16),
                      _buildReceiptImageButton(task, context),
                      const SizedBox(height: 16),
                      _buildAssignedToSection(task),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Cancelled By', _getSafeString(task.cancelledByName)),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Cancellation Reason', _getSafeString(task.cancellationReason)),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Delivered by', _getSafeString(task.completedBy)),
                      const SizedBox(height: 16),
                      _buildDetailItem(
                          'Order Number', _getSafeString(task.orderNumber)),
                      if (task.customerCareCompletionRemark.isNotEmpty &&
                          task.customerCareCompletionRemark != "-") ...[
                        const SizedBox(height: 16),
                        _buildDetailItem(
                            'Completion Remark', task.customerCareCompletionRemark),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _buildProductNamesOnly(ActivityModel activity) {
    List<Widget> productNames = [];
    if (activity.orderedProductsList != null &&
        activity.orderedProductsList!.isNotEmpty) {
      activity.orderedProductsList!.forEach((productId, productData) {
        if (productData is Map) {
          String productName =
              productData['NAME']?.toString() ?? 'Unknown Product';
          productNames.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                productName,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
      });
    } else if (activity.productModel.isNotEmpty) {
      for (var product in activity.productModel) {
        productNames.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              product.productName,
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        );
      }
    } else {
      if (activity.fiveGallon.isNotEmpty && activity.fiveGallon != '0') {
        productNames.add(Padding(padding: const EdgeInsets.only(bottom: 8.0), child: Text('Five Gallon Bottle', style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w500, fontSize: 14))));
      }
      if (activity.minidispenser.isNotEmpty && activity.minidispenser != '0') {
        productNames.add(Padding(padding: const EdgeInsets.only(bottom: 8.0), child: Text('Mini Dispenser', style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w500, fontSize: 14))));
      }
      if (activity.bottleRack.isNotEmpty && activity.bottleRack != '0') {
        productNames.add(Padding(padding: const EdgeInsets.only(bottom: 8.0), child: Text('Bottle Rack', style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w500, fontSize: 14))));
      }
      if (activity.hotcoolDispenser.isNotEmpty && activity.hotcoolDispenser != '0') {
        productNames.add(Padding(padding: const EdgeInsets.only(bottom: 8.0), child: Text('Hot/Cool Dispenser', style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w500, fontSize: 14))));
      }
    }
    if (productNames.isEmpty) {
      productNames.add(Text('No products', style: GoogleFonts.poppins(color: black5454, fontSize: 14)));
    }
    return productNames;
  }

  List<Widget> _buildProductQuantitiesOnly(ActivityModel activity) {
    List<Widget> quantities = [];
    if (activity.orderedProductsList != null &&
        activity.orderedProductsList!.isNotEmpty) {
      activity.orderedProductsList!.forEach((productId, productData) {
        if (productData is Map) {
          String quantity = productData['QUANTITY']?.toString() ?? '0';
          quantities.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                quantity,
                style: GoogleFonts.poppins(
                  color: black1111,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        }
      });
    } else if (activity.productModel.isNotEmpty) {
      for (var product in activity.productModel) {
        quantities.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              product.quantity.toString(),
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        );
      }
    } else {
      if (activity.fiveGallon.isNotEmpty && activity.fiveGallon != '0') {
        quantities.add(Padding(padding: const EdgeInsets.only(bottom: 8.0), child: Text(activity.fiveGallon, style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w500, fontSize: 14))));
      }
      if (activity.minidispenser.isNotEmpty && activity.minidispenser != '0') {
        quantities.add(Padding(padding: const EdgeInsets.only(bottom: 8.0), child: Text(activity.minidispenser, style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w500, fontSize: 14))));
      }
      if (activity.bottleRack.isNotEmpty && activity.bottleRack != '0') {
        quantities.add(Padding(padding: const EdgeInsets.only(bottom: 8.0), child: Text(activity.bottleRack, style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w500, fontSize: 14))));
      }
      if (activity.hotcoolDispenser.isNotEmpty && activity.hotcoolDispenser != '0') {
        quantities.add(Padding(padding: const EdgeInsets.only(bottom: 8.0), child: Text(activity.hotcoolDispenser, style: GoogleFonts.poppins(color: black1111, fontWeight: FontWeight.w500, fontSize: 14))));
      }
    }
    if (quantities.isEmpty) {
      quantities.add(Text('-', style: GoogleFonts.poppins(color: black5454, fontSize: 14)));
    }
    return quantities;
  }

  List<Widget> _buildDeliveredProductNames(
      CustomerCareWebMainProvider carePro) {
    final bill = carePro.phoneOrderedBill;
    final bool hasFiveGallon = bill != null && bill.filledFiveGallonBottle != 0;
    final bool hasProducts = bill != null && bill.products.isNotEmpty;

    if (!hasProducts && !hasFiveGallon) {
      return [
        Text(
          'No delivered products',
          style: GoogleFonts.poppins(
            color: black5454,
            fontSize: 14,
          ),
        ),
      ];
    }

    final List<Widget> names = [];

    if (hasFiveGallon) {
      names.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            'Five Gallon Bottle',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      );
    }

    if (hasProducts) {
      names.addAll(bill.products.map((product) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            product.name.isNotEmpty ? product.name : '-',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        );
      }));
    }

    return names;
  }

  List<Widget> _buildDeliveredProductQuantities(
      CustomerCareWebMainProvider carePro) {
    final bill = carePro.phoneOrderedBill;
    final bool hasFiveGallon = bill != null && bill.filledFiveGallonBottle != 0;
    final bool hasProducts = bill != null && bill.products.isNotEmpty;

    if (!hasProducts && !hasFiveGallon) {
      return [
        Text(
          '-',
          style: GoogleFonts.poppins(
            color: black5454,
            fontSize: 14,
          ),
        ),
      ];
    }

    final List<Widget> quantities = [];

    if (hasFiveGallon) {
      quantities.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            bill.filledFiveGallonBottle.toString(),
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      );
    }

    if (hasProducts) {
      quantities.addAll(bill.products.map((product) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            product.quantity.toString(),
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        );
      }));
    }

    return quantities;
  }

  Widget _buildDeliveredAndExpectedSection(ActivityModel activity) {
    final hasDelivered = activity.deliveredDate != null &&
        activity.deliveredDate != "-" &&
        activity.deliveredDate.toString().trim().isNotEmpty &&
        activity.deliveredDate.toString().trim() != "null";
    final hasExpected = activity.expectedDelivery.isNotEmpty &&
        activity.expectedDelivery != "-" &&
        activity.expectedDelivery != "null" &&
        activity.expectedDelivery != "N/A";

    final isDelivered = getPhoneOrderDeliveredDate(activity) != "-" &&
        activity.phoneOrderDeliveryStatus.trim().toUpperCase() != "CANCELLED" &&
        activity.cancelledOrderStatus.trim().toUpperCase() != "CANCELLED";

    if (hasDelivered && hasExpected) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isDelivered) ...[
            _buildDetailItem('Delivered Date', getPhoneOrderDeliveredDate(activity)),
            const SizedBox(height: 16),
            _buildDetailItem('Delivered Time', getPhoneOrderDeliveryTime(activity)),
            const SizedBox(height: 16),
          ],
          _buildDetailItem('Expected Delivery', getPhoneOrderExpectedDelivery(activity)),
        ],
      );
    }

    return FutureBuilder<void>(
      future: _resolvePhoneOrderDeliveryFields(activity),
      builder: (context, snapshot) {
        final isDelivResolved = getPhoneOrderDeliveredDate(activity) != "-" &&
            activity.phoneOrderDeliveryStatus.trim().toUpperCase() != "CANCELLED" &&
            activity.cancelledOrderStatus.trim().toUpperCase() != "CANCELLED";
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isDelivResolved) ...[
              _buildDetailItem('Delivered Date', getPhoneOrderDeliveredDate(activity)),
              const SizedBox(height: 16),
              _buildDetailItem('Delivered Time', getPhoneOrderDeliveryTime(activity)),
              const SizedBox(height: 16),
            ],
            _buildDetailItem('Expected Delivery', getPhoneOrderExpectedDelivery(activity)),
          ],
        );
      },
    );
  }

  Future<void> _resolvePhoneOrderDeliveryFields(ActivityModel activity) async {
    final hasDelivered = activity.deliveredDate != null &&
        activity.deliveredDate != "-" &&
        activity.deliveredDate.toString().trim().isNotEmpty &&
        activity.deliveredDate.toString().trim() != "null";
    final hasExpected = activity.expectedDelivery.isNotEmpty &&
        activity.expectedDelivery != "-" &&
        activity.expectedDelivery != "null" &&
        activity.expectedDelivery != "N/A";

    if (hasDelivered && hasExpected) return;

    void extractFields(Map<String, dynamic>? data) {
      if (data == null) return;
      if (!hasDelivered) {
        final dDate = data['DELIVERED_DATE'];
        if (dDate != null && dDate != "-" && dDate.toString().trim().isNotEmpty && dDate != "null") {
          activity.deliveredDate = dDate;
        }
      }
      if (!hasExpected) {
        final exp = data['EXPECTED_DELIVERY'];
        if (exp != null && exp != "-" && exp.toString().trim().isNotEmpty && exp != "null") {
          activity.expectedDelivery = exp.toString().trim();
        }
      }
    }

    final id = activity.id.trim();
    final pId = activity.phoneOrderId.trim();

    if (id.isNotEmpty && id != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('CUSTOMER_CARE_LOGS').doc(id).get();
        if (doc.exists && doc.data() != null) {
          extractFields(doc.data());
        }
      } catch (_) {}
    }

    if (pId.isNotEmpty && pId != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('PHONE_ORDERS').doc(pId).get();
        if (doc.exists && doc.data() != null) {
          extractFields(doc.data());
        }
      } catch (_) {}
    }

    if (id.isNotEmpty && id != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('PHONE_ORDERS').doc(id).get();
        if (doc.exists && doc.data() != null) {
          extractFields(doc.data());
        }
      } catch (_) {}
    }
  }

  Widget _buildCancelledDateTimeItem(ActivityModel activity) {
    if (activity.cancelledDate != null &&
        activity.cancelledDate != "-" &&
        activity.cancelledDate.toString().trim().isNotEmpty &&
        activity.cancelledDate.toString().trim() != "null") {
      return _buildDetailItem(
          'Cancelled date & time', _formatActivityDateTime(activity.cancelledDate));
    }

    final isCancelled = activity.phoneOrderDeliveryStatus.toUpperCase() == "CANCELLED" ||
        activity.cancelledOrderStatus.toUpperCase() == "CANCELLED" ||
        activity.customerStatus.toUpperCase() == "CANCELLED" ||
        activity.otherCallStatus.toUpperCase() == "CANCELLED" ||
        activity.callType.toUpperCase().contains("CANCEL") ||
        (activity.cancelledByName.isNotEmpty && activity.cancelledByName != "-") ||
        (activity.cancellationReason.isNotEmpty && activity.cancellationReason != "-");
    if (!isCancelled) {
      return _buildDetailItem('Cancelled date & time', "-");
    }

    return FutureBuilder<dynamic>(
      future: _resolveCancelledDate(activity),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data != null && snapshot.data != "-") {
          return _buildDetailItem('Cancelled date & time', _formatActivityDateTime(snapshot.data));
        }
        return _buildDetailItem('Cancelled date & time', "-");
      },
    );
  }

  Future<dynamic> _resolveCancelledDate(ActivityModel activity) async {
    if (activity.cancelledDate != null &&
        activity.cancelledDate != "-" &&
        activity.cancelledDate.toString().trim().isNotEmpty &&
        activity.cancelledDate.toString().trim() != "null") {
      return activity.cancelledDate;
    }

    final targetId = activity.id.trim();
    if (targetId.isNotEmpty && targetId != "-") {
      try {
        final doc = await FirebaseFirestore.instance.collection('PHONE_ORDERS').doc(targetId).get();
        if (doc.exists && doc.data() != null) {
          final cDate = doc.data()!['CANCELLED_DATE'];
          if (cDate != null && cDate != "-" && cDate.toString().trim().isNotEmpty && cDate != "null") {
            activity.cancelledDate = cDate;
            return cDate;
          }
        }
      } catch (_) {}
      try {
        final doc = await FirebaseFirestore.instance.collection('CUSTOMER_CARE_LOGS').doc(targetId).get();
        if (doc.exists && doc.data() != null) {
          final cDate = doc.data()!['CANCELLED_DATE'];
          if (cDate != null && cDate != "-" && cDate.toString().trim().isNotEmpty && cDate != "null") {
            activity.cancelledDate = cDate;
            return cDate;
          }
        }
      } catch (_) {}
    }
    return "-";
  }

  Widget _buildAssignedToSection(ActivityModel activity) {
    if (activity.assignedTo.trim().toLowerCase() == 'route') {
      return _buildDetailItem(
        'Assigned to',
        activity.assignedRoute.isNotEmpty && activity.assignedRoute != '-'
            ? activity.assignedRoute
            : '-',
      );
    } else {
      return activity.assignedExecutiveStaffName.isNotEmpty
          ? _buildDetailItemList(
              'Assigned to', activity.assignedExecutiveStaffName)
          : _buildDetailItemList('Assigned to', activity.assignedStaffName);
    }
  }

  Widget _buildDetailItemList(
      String label,
      List<String> values, {
        bool isClickable = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              color: black5454,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          if (values.isNotEmpty)
            ...values.map(
                  (value) => Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(
                  value,
                  style: GoogleFonts.poppins(
                    color: isClickable ? const Color(0xff3F9DD1) : black1111,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    decoration: isClickable
                        ? TextDecoration.underline
                        : TextDecoration.none,
                  ),
                ),
              ),
            )
          else
            Text(
              '-',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildReceiptImageButton(ActivityModel activity, BuildContext context) {
    return InkWell(
      onTap: () async {
        final cachedImg = activity.photo ?? activity.transactionImage;
        if (cachedImg != null && cachedImg.isNotEmpty) {
          _showImageViewer(context, cachedImg, activity.id);
          return;
        }

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(
            child: CircularProgressIndicator(),
          ),
        );
        try {
          DocumentSnapshot<Map<String, dynamic>>? doc;
          String targetId = activity.id.trim();
          if (targetId != "-" && targetId.isNotEmpty) {
            final docRef = await FirebaseFirestore.instance
                .collection('PHONE_ORDERS')
                .doc(targetId)
                .get();
            if (docRef.exists) {
              doc = docRef;
            }
          }

          if (doc == null || !doc.exists) {
            if (activity.orderNumber.isNotEmpty &&
                activity.orderNumber != "-") {
              final querySnap = await FirebaseFirestore.instance
                  .collection('PHONE_ORDERS')
                  .where('ORDER_NUMBER', isEqualTo: activity.orderNumber)
                  .limit(1)
                  .get();
              if (querySnap.docs.isNotEmpty) {
                doc = querySnap.docs.first;
              }
            }
          }

          if (doc == null || !doc.exists) {
            if (targetId != "-" && targetId.isNotEmpty) {
              final docRef = await FirebaseFirestore.instance
                  .collection('CUSTOMER_CARE_LOGS')
                  .doc(targetId)
                  .get();
              if (docRef.exists) {
                doc = docRef;
              }
            }
          }

          if (context.mounted) {
            Navigator.pop(context);
          }
          if (doc != null && doc.exists && doc.data() != null) {
            final data = doc.data()!;
            dynamic rawImg = data['TRANSACTION_IMAGE'] ??
                data['DOCUMENT_IMAGE'] ??
                data['image'] ??
                data['photo'];
            Uint8List? fetchedBytes;
            if (rawImg is Blob) {
              fetchedBytes = rawImg.bytes;
            } else if (rawImg is Uint8List) {
              fetchedBytes = rawImg;
            } else if (rawImg is List) {
              fetchedBytes = Uint8List.fromList(List<int>.from(rawImg));
            } else if (rawImg is String && rawImg.trim().isNotEmpty) {
              try {
                String base64Str = rawImg.trim();
                if (base64Str.contains(',')) {
                  base64Str = base64Str.split(',').last;
                }
                fetchedBytes = base64Decode(base64Str);
              } catch (_) {}
            }
            if (fetchedBytes != null && fetchedBytes.isNotEmpty) {
              if (fetchedBytes[0] != 0xFF && fetchedBytes[0] != 0x89) {
                try {
                  String str = utf8.decode(fetchedBytes).trim();
                  if (str.contains(',')) {
                    str = str.split(',').last;
                  }
                  fetchedBytes = base64Decode(str);
                } catch (_) {}
              }
            }

            if (fetchedBytes != null && context.mounted) {
              activity.photo = fetchedBytes;
              activity.transactionImage = fetchedBytes;
              _showImageViewer(context, fetchedBytes, activity.id);
              return;
            }
          }
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('No image available')),
            );
          }
        } catch (e) {
          if (context.mounted) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error loading image: $e')),
            );
          }
        }
      },
      child: Container(
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(8)),
            color: Color(0xffDBF3FF)),
        height: 38,
        width: 140,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/web/icons/blueImageIcon.svg',
              width: 18,
            ),
            const SizedBox(width: 5),
            Text(
              'View Image',
              style: GoogleFonts.poppins(
                color: const Color(0xff2C3F9D),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getPhoneOrderDeliveredDate(ActivityModel activity) {
    if (activity.deliveredDate != null &&
        activity.deliveredDate != "-" &&
        activity.deliveredDate.toString().trim().isNotEmpty &&
        activity.deliveredDate.toString().trim() != "null") {
      final formattedDate = _formatDateStringToWords(activity.deliveredDate);
      if (formattedDate != "-") {
        return formattedDate;
      }
    }
    return "-";
  }

  String getPhoneOrderExpectedDelivery(ActivityModel activity) {
    if (activity.expectedDelivery.isNotEmpty &&
        activity.expectedDelivery != "-" &&
        activity.expectedDelivery != "null" &&
        activity.expectedDelivery != "N/A") {
      return activity.expectedDelivery.trim();
    }
    return "-";
  }

  String getPhoneOrderDeliveryTime(ActivityModel activity) {
    if (activity.deliveredDate != null &&
        activity.deliveredDate != "-" &&
        activity.deliveredDate.toString().trim().isNotEmpty &&
        activity.deliveredDate.toString().trim() != "null") {
      final t = formatTimeToAMPM(activity.deliveredDate);
      if (t != "-") return t;
    }
    return "-";
  }

  String getBookingDateTime(ActivityModel task) {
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
      } else if (task.createdDateTime.year > 1970) {
        dateTime = task.createdDateTime;
      }

      if (dateTime != null) {
        final uaeDateTime = dateTime.toUtc().add(const Duration(hours: 4));
        return DateFormat('dd MMMM yyyy, hh:mm a').format(uaeDateTime);
      }

      final dateOnly = _formatTaskDateOnly(task);
      final timeOnly = _formatTaskTimeOnly(task);
      if (dateOnly != '-' && timeOnly != '-') {
        return '$dateOnly, $timeOnly';
      } else if (dateOnly != '-') {
        return dateOnly;
      }
      return '-';
    } catch (_) {
      return '-';
    }
  }

  String _formatEffectiveDateTime(dynamic rawVal) {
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
        if (dt.hour != 0 || dt.minute != 0) {
          return DateFormat('dd MMMM yyyy, hh:mm a').format(dt);
        } else {
          return DateFormat('dd MMMM yyyy').format(dt);
        }
      }
    } catch (_) {}

    return trimmed;
  }

  String getEffectiveDateTime(ActivityModel task) {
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

  String formatTimeToAMPM(dynamic rawVal) {
    if (rawVal == null) return "-";
    String str = rawVal.toString().trim();
    if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A' || str == '---') {
      return "-";
    }

    if (RegExp(r'^\d{1,2}:\d{2}\s*(?:AM|PM|am|pm)$').hasMatch(str)) {
      return str;
    }

    if (rawVal is Timestamp) {
      return DateFormat('hh:mm a').format(rawVal.toDate());
    }
    if (rawVal is DateTime) {
      return DateFormat('hh:mm a').format(rawVal);
    }

    final ts = int.tryParse(str);
    if (ts != null && ts > 0) {
      DateTime dt = ts.toString().length == 10
          ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
          : DateTime.fromMillisecondsSinceEpoch(ts);
      final uaeDt = dt.toUtc().add(const Duration(hours: 4));
      return DateFormat('hh:mm a').format(uaeDt);
    }

    DateTime? dt = DateTime.tryParse(str);
    if (dt != null) {
      return DateFormat('hh:mm a').format(dt);
    }

    try {
      return DateFormat('hh:mm a').format(DateFormat('HH:mm:ss').parse(str));
    } catch (_) {}
    try {
      return DateFormat('hh:mm a').format(DateFormat('HH:mm').parse(str));
    } catch (_) {}

    return str;
  }

  Widget _buildNewConnectionDetailsLayout(
      ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row 1: Region, Route, Location, Customer Type, Customer Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Region', _getSafeString(task.customerRegion))),
            Expanded(
                child: _buildDetailItem(
                    'Route', _getSafeString(task.customerRoute))),
            Expanded(
                child: _buildDetailItem(
                    'Location', _getSafeString(task.location))),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', _getSafeString(task.customerCategory))),
            Expanded(
                child: _buildDetailItem(
                    'Customer Name', _getSafeString(task.customerName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Mobile Number, WhatsApp Number, Service Day, Required Bottles, Building Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Mobile Number',
                    _getSafeString(task.customerMainPhoneNumber))),
            Expanded(
                child: _buildDetailItem('WhatsApp Number',
                    _getSafeString(task.customerMainPhoneNumber))),
            Expanded(
                child: _buildDetailItem(
                    'Service Days', _getSafeStringFromList(task.deliveryDays))),
            Expanded(
                child: _buildDetailItem(
                    'Required Bottles', task.requiredBottles.toString())),
            Expanded(
                child: _buildDetailItem('Building Name',
                    _getSafeString(task.customerBuildingName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Building Number, Floor Number, Room Number, Building Location, Street Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Building Number', _getSafeString(task.buildingNumber))),
            Expanded(
                child: _buildDetailItem(
                    'Floor Number', _getSafeString(task.customerFloorNo))),
            Expanded(
                child: _buildDetailItem(
                    'Room Number', _getSafeString(task.customerRoomNo))),
            Expanded(
              child: InkWell(
                onTap: () {
                  print('Building location clicked: ${task.location}');
                },
                child: _buildDetailItem(
                    'Building Location', _getSafeString(task.location),
                    isClickable: true),
              ),
            ),
            Expanded(
                child: _buildDetailItem(
                    'Street Name', _getSafeString(task.streetName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 4: Email, Current Consumption, Current Amount, DND Status, Current Supplier
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Email', _getSafeString(task.email))),
            Expanded(
                child: _buildDetailItem(
                    'Current Consumption', task.requiredBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Current Amount',
                    task.customerPrice != 0
                        ? '${task.customerPrice} AED'
                        : 'N/A')),
            Expanded(
                child: _buildDetailItem(
                    'DND Status', _getSafeString(task.dndStatus))),
            Expanded(
                child: _buildDetailItem(
                    'Current Supplier', _getSafeString(task.currentSupplier))),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Booking Date', getBookingDateTime(task))),
            Expanded(
                child: _buildDetailItem(
                    'Effective date', getEffectiveDateTime(task))),
            Expanded(
                child: _buildDetailItem(
                    'Booking Time', _getBookingTime(task))),
            Expanded(
                child: _buildDetailItem(
                    'Order Number', _getSafeString(task.orderNumber))),
            Expanded(
                child: _buildDetailItem(
                    'Attending by', _getSafeString(task.attentingBy))),
            Expanded(child: _buildAssignedToSection(task)),
          ],
        ),
        const SizedBox(height: 16),

        // Row 5: Remarks, Added Agent, Completed by, Rescheduled Date, Rescheduled Reason
        Row(
          children: [
            Expanded(
                child:
                    _buildDetailItem('Remarks', _getSafeString(task.remarks))),
            Expanded(
                child: _buildDetailItem('Added Agent', _getAgentName(task))),
            Expanded(
                child: _buildDetailItem(
                    'Completed by', _getSafeString(task.completedBy))),
            Expanded(
                child: _buildDetailItem(
                    'Rescheduled Date', _formatDateStringToWords(task.rescheduledDate))),
            Expanded(
                child: _buildDetailItem(
                    'Rescheduled reason', _getSafeString(task.rescheduledReason))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 6: Credit customer fields
        if (task.creditCustomer.toLowerCase() == "yes")
          Row(
            children: [
              Expanded(
                  child: _buildDetailItem(
                      'Credit Limit', _getSafeString(task.creditLimit))),
              Expanded(
                  child: _buildDetailItem(
                      'Payment Term', _getSafeString(task.paymentTerm))),
              Expanded(
                  child: _buildDetailItem(
                      'Payment Mode', _getSafeString(task.paymentMode))),
              const Expanded(child: SizedBox()),
              const Expanded(child: SizedBox()),
            ],
          ),
      ],
    );
  }

  Widget _buildNewCustomerDetailsLayout(
      ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row 1: Region, Route, Location, Customer Type, Customer Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Region', _getSafeString(task.customerRegion))),
            Expanded(
                child: _buildDetailItem(
                    'Route', _getSafeString(task.customerRoute))),
            Expanded(
                child: _buildDetailItem(
                    'Location', _getSafeString(task.location))),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', _getSafeString(task.customerCategory))),
            Expanded(
                child: _buildDetailItem(
                    'Customer Name', _getSafeString(task.customerName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Mobile Number, WhatsApp Number, Service Day, Required Bottles, Building Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Mobile Number',
                    _getSafeString(task.customerMainPhoneNumber))),
            Expanded(
                child: _buildDetailItem('WhatsApp Number',
                    _getSafeString(task.customerMainPhoneNumber))),
            Expanded(
                child: _buildDetailItem(
                    'Service Day', _getSafeListAsString(task.deliveryDay))),
            Expanded(
                child: _buildDetailItem(
                    'Required Bottles', task.requiredBottles.toString())),
            Expanded(
                child: _buildDetailItem('Building Name',
                    _getSafeString(task.customerBuildingName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Building Number, Floor Number, Room Number, Building Location, Street Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Building Number',
                    _getSafeString(task.customerBuildingName))),
            Expanded(
                child: _buildDetailItem(
                    'Floor Number', _getSafeString(task.customerFloorNo))),
            Expanded(
                child: _buildDetailItem(
                    'Room Number', _getSafeString(task.customerRoomNo))),
            Expanded(
              child: InkWell(
                onTap: () {
                  print('Building location clicked: ${task.location}');
                },
                child: _buildDetailItem(
                    'Building Location', _getSafeString(task.location),
                    isClickable: true),
              ),
            ),
            Expanded(
                child: _buildDetailItem(
                    'Street Name', _getSafeString(task.streetName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 4: Email, Current Consumption, Current Amount, DND Status, Current Supplier
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Email', _getSafeString(task.email))),
            Expanded(
                child: _buildDetailItem(
                    'Current Consumption', task.requiredBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Current Amount', '')),
            Expanded(
                child: _buildDetailItem(
                    'DND Status', 'On')),
            Expanded(
                child: _buildDetailItem(
                    'Current Supplier', '')),
          ],
        ),
        const SizedBox(height: 16),

        // Row 5: Remarks, Added Agent, View Image Button
        Row(
          children: [
            Expanded(
                child:
                    _buildDetailItem('Remarks', _getSafeString(task.remarks))),
            Expanded(
                child: _buildDetailItem('Added Agent', _getAgentName(task))),
            Expanded(
              child: task.photo != null
                  ? InkWell(
                      onTap: () {
                        try {
                          _showImageViewer(context, task.photo!, task.id);
                        } catch (e) {
                          print('Error showing image viewer: $e');
                        }
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            color: Color(0xffDBF3FF)),
                        width: 151,
                        height: 41,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/web/icons/blueImageIcon.svg',
                              width: 19,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'View Image',
                              style: GoogleFonts.poppins(
                                color: const Color(0xff2C3F9D),
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : _buildDetailItem('Image', 'No image'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOtherCallDetailsLayout(
      ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),

        // Added Agent and View Image Button
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              width: 190,
              child: _buildDetailItem('Added Agent', _getAgentName(task)),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 190,
              child: _buildDetailItem(
                  'Completed by', _getSafeString(task.completedBy)),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 190,
              child: _buildDetailItem(
                  'Booking Date', getBookingDateTime(task)),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 190,
              child: _buildDetailItem(
                  'Booking Time', _getBookingTime(task)),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 161,
              child: task.photo != null
                  ? InkWell(
                      onTap: () {
                        try {
                          _showImageViewer(context, task.photo!, task.id);
                        } catch (e) {
                          print('Error showing image viewer: $e');
                        }
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                            borderRadius:
                                BorderRadius.all(Radius.circular(8)),
                            color: Color(0xffDBF3FF)),
                        width: 151,
                        height: 41,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                                'assets/web/icons/blueImageIcon.svg',
                                width: 19),
                            const SizedBox(width: 5),
                            Text(
                              'View Image',
                              style: GoogleFonts.poppins(
                                color: const Color(0xff2C3F9D),
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : _buildDetailItem('Image', 'No image'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            SizedBox(
              width: 190,
              child: _buildDetailItem(
                  'Effective date', getEffectiveDateTime(task)),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 190,
              child: _buildDetailItem(
                  'Attending by', _getSafeString(task.attentingBy)),
            ),
            const SizedBox(width: 10),
            SizedBox(
                width: 190,
                child: _buildDetailItem(
                    'Order Number', _getSafeString(task.orderNumber))),
            if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-") ...[
              const SizedBox(width: 10),
              SizedBox(
                width: 190,
                child: _buildDetailItem(
                    'Completion Remark', task.customerCareCompletionRemark),
              ),
            ],
          ],
        ),
        const SizedBox(height: 16),
        // Remarks section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Remarks',
              style: GoogleFonts.poppins(
                color: black5454,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              task.remarks.isNotEmpty
                  ? task.remarks
                  : 'No remarks available',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildCallBackDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: _buildDetailItem('Added Agent', _getAgentName(task)),
            ),
            Expanded(
              child: _buildAssignedToSection(task),
            ),
            Expanded(
              child: _buildDetailItem(
                  'Completed by', _getSafeString(task.completedBy)),
            ),
            Expanded(
                child: _buildDetailItem('Booking Date', getBookingDateTime(task))),
            Expanded(
                child: _buildDetailItem('Effective date', getEffectiveDateTime(task))),
            Expanded(
                child: _buildDetailItem('Booking Time', _getBookingTime(task))),
            if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
              Expanded(
                child: _buildDetailItem(
                    'Completion Remark', task.customerCareCompletionRemark),
              ),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Attending by', _getSafeString(task.attentingBy))),
            Expanded(
                child: _buildDetailItem(
                    'Order Number', _getSafeString(task.orderNumber))),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }


  Widget _buildOrderRow(
    String product,
    String quantity,
  ) {
    return Container(
      padding: const EdgeInsets.only(top: 12, right: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product,
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
          Text(
            quantity,
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }

  // New method to build ordered products rows from ORDERED_PRODUCTS database field
  List<Widget> _buildOrderedProductsRows(
      Map<String, dynamic> orderedProductsList) {
    List<Widget> rows = [];

    try {
      print('Building ordered products rows from: $orderedProductsList');

      // Iterate through the ordered products map
      orderedProductsList.forEach((productId, productData) {
        if (productData is Map) {
          String productName =
              productData['NAME']?.toString() ?? 'Unknown Product';
          String category = productData['CATEGORY']?.toString() ?? '';
          String quantity = productData['QUANTITY']?.toString() ?? '0';
          String price = productData['PRICE']?.toString() ?? '0';
          String totalPrice = productData['TOTAL_PRICE']?.toString() ?? '0';

          // Display product with category if available
          
          String displayName =
              category.isNotEmpty ? '$productName ($category)' : productName;

          rows.add(_buildOrderRow(displayName, quantity));

          print('Added product: $displayName, Quantity: $quantity');
        }
      });
    } catch (e) {
      print('Error building ordered products rows: $e');
      rows.add(_buildOrderRow('Error loading products', 'N/A'));
    }

    // If no products found, show a message
    if (rows.isEmpty) {
      rows.add(_buildOrderRow('No products available', 'N/A'));
    }

    return rows;
  }

  // Helper methods to extract real data from ActivityModel
  String _getOrderDetailsTitle(String callType) {
    switch (callType.toUpperCase()) {
      case 'PHONEORDER':
        return 'Phone Order Details';
      case 'TICKET':
        return 'Ticket Details';
      case 'SERVICE_REQUEST':
        return 'Service Request Details';
      case 'NEW CUSTOMER':
        return '';
      case 'PRODUCT RETURN':
        return 'Product Return Details';
      case 'NEW_CONNECTION':
        return 'New Connection Details';
      case 'SHIFT_LOCATION':
        return 'Location Shift Details';
      case 'OTHERCALL':
        return 'Details';
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
        return 'Vacation Details';
      default:
        return 'Call Back Details';
    }
  }

  List<Widget> _buildProductRows(ActivityModel task) {
    List<Widget> rows = [];

    // Handle different call types
    switch (task.callType.toUpperCase()) {
      case 'PHONEORDER':
        // First try to display from orderedProductsList (ORDERED_PRODUCTS from database)
        if (task.orderedProductsList != null &&
            task.orderedProductsList!.isNotEmpty) {
          rows.addAll(_buildOrderedProductsRows(task.orderedProductsList!));
        }
        // Then fallback to productModel
        else if (task.productModel.isNotEmpty) {
          for (var product in task.productModel) {
            rows.add(_buildOrderRow(
              product.productName,
              product.quantity.toString(),
            ));
          }
        } else {
          // Final fallback to individual product fields if productModel is empty
          if (task.fiveGallon.isNotEmpty && task.fiveGallon != '0') {
            rows.add(_buildOrderRow('Five Gallon Bottle', task.fiveGallon));
          }
          if (task.minidispenser.isNotEmpty && task.minidispenser != '0') {
            rows.add(_buildOrderRow('Mini Dispenser', task.minidispenser));
          }
          if (task.bottleRack.isNotEmpty && task.bottleRack != '0') {
            rows.add(_buildOrderRow('Bottle Rack', task.bottleRack));
          }
          if (task.hotcoolDispenser.isNotEmpty &&
              task.hotcoolDispenser != '0') {
            rows.add(
                _buildOrderRow('Hot/Cool Dispenser', task.hotcoolDispenser));
          }
        }
        break;

      case 'PRODUCT RETURN':
        // Display return product data
        if (task.productReturnData != null) {
          final fiveGallonData = task.productReturnData!['fiveGallonBottle'];
          if (fiveGallonData != null && fiveGallonData['quantity'] > 0) {
            rows.add(_buildOrderRow(
                'Five Gallon Bottle', fiveGallonData['quantity'].toString()));
          }

          final products = task.productReturnData!['products'];
          if (products != null) {
            products.forEach((productId, productData) {
              if (productData['quantity'] > 0) {
                rows.add(_buildOrderRow(
                  productData['name'] ?? 'Product $productId',
                  productData['quantity'].toString(),
                ));
              }
            });
          }
        }
        break;

      case 'SHIFT_LOCATION':
        // First try to display from orderedProductsList (ORDERED_PRODUCTS from database)
        if (task.orderedProductsList != null &&
            task.orderedProductsList!.isNotEmpty) {
          rows.addAll(_buildOrderedProductsRows(task.orderedProductsList!));
        }
        // Then fallback to individual product fields
        else {
          if (task.requiredBottles > 0) {
            rows.add(_buildOrderRow(
                'Required Bottles', task.requiredBottles.toString()));
          }
          if (task.dsrBottles.isNotEmpty && task.dsrBottles != '0') {
            rows.add(_buildOrderRow(
                'DSR Bottles', task.customerDsrBottles.toString()));
          }
        }
        break;

      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
        // First try to display from orderedProductsList (ORDERED_PRODUCTS from database)
        if (task.orderedProductsList != null &&
            task.orderedProductsList!.isNotEmpty) {
          rows.addAll(_buildOrderedProductsRows(task.orderedProductsList!));
        }
        // Then fallback to individual product fields
        else {
          if (task.requiredBottles > 0) {
            rows.add(_buildOrderRow(
                'Required Bottles', task.requiredBottles.toString()));
          }
          if (task.dsrBottles.isNotEmpty && task.dsrBottles != '0') {
            rows.add(_buildOrderRow(
                'DSR Bottles', task.customerDsrBottles.toString()));
          }
        }
        break;

      default:
        // For other call types, show a generic message
        rows.add(_buildOrderRow('No products', 'N/A'));
    }

    // If no products found, show a message
    if (rows.isEmpty) {
      rows.add(_buildOrderRow('No products available', 'N/A'));
    }

    return rows;
  }

  String _formatDateStringToWords(dynamic rawVal) {
    if (rawVal == null) return "-";
    String str = rawVal.toString().trim();
    if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A' || str == '---') {
      return "-";
    }

    if (RegExp(r'^\d{2}\s+[A-Za-z]+\s+\d{4}$').hasMatch(str)) {
      return str;
    }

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
      return DateFormat('dd MMMM yyyy').format(dt);
    }
    return str;
  }

  String _formatTaskDateOnly(ActivityModel task) {
    final ct = task.callType.trim().toUpperCase();
    if (ct == 'NEW CUSTOMER' ||
        ct == 'NEW_CUSTOMER' ||
        ct == 'EXISTING CUSTOMER' ||
        ct == 'EXISTING_CUSTOMER' ||
        ct == 'NEW CONNECTION' ||
        ct == 'NEW_CONNECTION') {
      if (task.createdDateTime.year > 1970) {
        return DateFormat('dd MMMM yyyy').format(task.createdDateTime);
      }
    }

    if (task.effectiveDate.year > 1970) {
      return DateFormat('dd MMMM yyyy').format(task.effectiveDate);
    }

    String datePart = task.date.toString().trim();
    if (datePart.isNotEmpty && datePart != '-' && datePart.toLowerCase() != 'null') {
      return _formatDateStringToWords(datePart);
    }

    if (task.createdDateTime.year > 1970) {
      return DateFormat('dd MMMM yyyy').format(task.createdDateTime);
    }
    return '-';
  }

  String _formatTaskTimeOnly(ActivityModel task, [String? selectedCategory]) {
    String rawTime = _getCancelledDisplayTime(task, selectedCategory).trim();
    if (rawTime.isEmpty || rawTime == '-' || rawTime.toLowerCase() == 'null' || rawTime == 'n/a') {
      rawTime = task.time.toString().trim();
    }

    if (rawTime.isEmpty || rawTime == '-' || rawTime.toLowerCase() == 'null' || rawTime == 'n/a') {
      if (task.createdDateTime.year > 1970) {
        return DateFormat('hh:mm a').format(task.createdDateTime);
      }
      return '-';
    }

    final timeTs = int.tryParse(rawTime);
    if (timeTs != null && timeTs > 0) {
      DateTime dt = timeTs.toString().length == 10
          ? DateTime.fromMillisecondsSinceEpoch(timeTs * 1000)
          : DateTime.fromMillisecondsSinceEpoch(timeTs);
      final uaeDt = dt.toUtc().add(const Duration(hours: 4));
      return DateFormat('hh:mm a').format(uaeDt);
    }

    DateTime? dt = DateTime.tryParse(rawTime);
    if (dt != null) {
      return DateFormat('hh:mm a').format(dt);
    }

    try {
      DateTime parsedT = DateFormat('hh:mm a').parse(rawTime);
      return DateFormat('hh:mm a').format(parsedT);
    } catch (_) {}
    try {
      DateTime parsedT = DateFormat('h:mm a').parse(rawTime);
      return DateFormat('hh:mm a').format(parsedT);
    } catch (_) {}
    try {
      DateTime parsedT = DateFormat('HH:mm:ss').parse(rawTime);
      return DateFormat('hh:mm a').format(parsedT);
    } catch (_) {}
    try {
      DateTime parsedT = DateFormat('HH:mm').parse(rawTime);
      return DateFormat('hh:mm a').format(parsedT);
    } catch (_) {}

    return rawTime;
  }

  String _formatActivityDateTime(dynamic rawVal) {
    if (rawVal == null) return "-";
    String str = rawVal.toString().trim();
    if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A' || str == '---') return "-";

    DateTime? dt;
    bool hasTime = false;
    if (rawVal is Timestamp) {
      dt = rawVal.toDate();
      hasTime = true;
    } else if (rawVal is DateTime) {
      dt = rawVal;
      hasTime = (dt.hour != 0 || dt.minute != 0 || dt.second != 0);
    } else {
      final ts = int.tryParse(str);
      if (ts != null && ts > 0) {
        dt = ts.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
            : DateTime.fromMillisecondsSinceEpoch(ts);
        hasTime = true;
      }
      if (dt == null) {
        dt = DateTime.tryParse(str);
        if (dt != null && (str.contains(':') || dt.hour != 0 || dt.minute != 0 || dt.second != 0)) {
          hasTime = true;
        }
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd MMMM yyyy, hh:mm a').parse(str);
          hasTime = true;
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd MMM yyyy, hh:mm a').parse(str);
          hasTime = true;
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('yyyy-MM-dd HH:mm:ss').parse(str);
          hasTime = true;
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd-MM-yyyy HH:mm:ss').parse(str);
          hasTime = true;
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd-MM-yyyy hh:mm a').parse(str);
          hasTime = true;
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd-MM-yyyy').parse(str);
          hasTime = false;
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd/MM/yyyy').parse(str);
          hasTime = false;
        } catch (_) {}
      }
    }

    if (dt != null) {
      return hasTime
          ? DateFormat('dd MMMM yyyy, hh:mm a').format(dt)
          : DateFormat('dd MMMM yyyy').format(dt);
    }

    String formatted = ActivityModel.formatToUAEFormattedTime(rawVal);
    if (formatted != "-" && formatted.isNotEmpty) {
      DateTime? parsedFormatted = DateTime.tryParse(formatted);
      if (parsedFormatted != null) {
        return DateFormat('dd MMMM yyyy, hh:mm a').format(parsedFormatted);
      }
      return formatted;
    }
    return str;
  }

  String _getDeliveryDate(ActivityModel task) {
    String? rawDate;

    switch (task.callType.toUpperCase()) {
      case 'PHONEORDER':
        rawDate = task.phoneOrderDeliveryDate;
        break;
      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
        rawDate = task.deliveryDate;
        break;
      case 'SHIFT_LOCATION':
        rawDate = task.shiftedDate;
        break;
      default:
        return 'N/A';
    }

    if (rawDate.isEmpty || rawDate == '-' || rawDate == 'null') {
      if (task.effectiveDate.year > 1970) {
        return DateFormat('dd MMMM yyyy').format(task.effectiveDate);
      }
      return 'Not specified';
    }

    return _formatDateStringToWords(rawDate);
  }

  String _getBookingDate(ActivityModel task) {
    if (task.createdDateTime.year > 1970) {
      return DateFormat('dd MMMM yyyy').format(task.createdDateTime);
    }
    String datePart = task.date.toString().trim();
    if (datePart.isNotEmpty && datePart != '-' && datePart.toLowerCase() != 'null') {
      return _formatDateStringToWords(datePart);
    }
    if (task.effectiveDate.year > 1970) {
      return DateFormat('dd MMMM yyyy').format(task.effectiveDate);
    }
    return '-';
  }

  String _getBookingTime(ActivityModel task, [String? selectedCategory]) {
    if (task.createdDateTime.year > 1970) {
      return DateFormat('hh:mm a').format(task.createdDateTime);
    }
    return _formatTaskTimeOnly(task, selectedCategory);
  }

  // Convert fetched and displayed time of cancelled data into UAE Timestamp and addedDate format
  String _getCancelledDisplayTime(ActivityModel task, [String? selectedCategory]) {
    final oldFormat = task.time;

    final bool isCancelled = (selectedCategory != null &&
            (selectedCategory.trim().toUpperCase() == 'CANCELLED ORDERS' ||
                selectedCategory.trim().toUpperCase() == 'CANCELLED')) ||
        task.callType.trim().toUpperCase() == 'CANCELLED' ||
        task.callType.trim().toUpperCase() == 'CANCELLED_ORDER' ||
        task.callType.trim().toUpperCase() == 'CANCELLED ORDERS' ||
        task.callType.trim().toUpperCase() == 'CANCELLED_ORDERS' ||
        task.phoneOrderDeliveryStatus.trim().toUpperCase() == 'CANCELLED' ||
        task.calledStatus.trim().toUpperCase() == 'CANCELLED' ||
        task.cancelledOrderStatus.trim().toUpperCase() == 'CANCELLED';

    if (!isCancelled) {
      return oldFormat;
    }

    try {
      if (RegExp(r'^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$')
          .hasMatch(oldFormat.trim())) {
        return oldFormat.trim();
      }

      final parsedDate = _extractCancelledDateTime(task);
      if (parsedDate == null) {
        return oldFormat;
      }

      Timestamp getUAETimestamp() {
        final now = parsedDate.toUtc();
        final uaeTime = DateTime(
          now.year,
          now.month,
          now.day,
          now.hour + 4,
          now.minute,
          now.second,
          0,
          0,
        );
        return Timestamp.fromMillisecondsSinceEpoch(
          uaeTime.millisecondsSinceEpoch,
        );
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();

      String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";

      return addedDate;
    } catch (e) {
      return oldFormat;
    }
  }

  DateTime? _extractCancelledDateTime(ActivityModel task) {
    final timeStr = task.time.trim();
    final timeTs = int.tryParse(timeStr);
    if (timeTs != null && timeStr.length >= 10) {
      return timeStr.length == 10
          ? DateTime.fromMillisecondsSinceEpoch(timeTs * 1000, isUtc: true)
          : DateTime.fromMillisecondsSinceEpoch(timeTs, isUtc: true);
    }

    final actionDt = task.statusActionDateTime.trim();
    if (actionDt.isNotEmpty && actionDt != '-' && actionDt != 'null') {
      final parsedAction = DateTime.tryParse(actionDt);
      if (parsedAction != null) return parsedAction;
      try {
        return DateFormat('dd-MM-yyyy hh:mm a').parse(actionDt);
      } catch (_) {}
      try {
        return DateFormat('dd-MM-yyyy HH:mm:ss').parse(actionDt);
      } catch (_) {}
      try {
        return DateFormat('dd/MM/yyyy hh:mm a').parse(actionDt);
      } catch (_) {}
      try {
        return DateFormat('dd/MM/yyyy HH:mm:ss').parse(actionDt);
      } catch (_) {}
    }

    if (timeStr.isNotEmpty && timeStr != '-' && timeStr != 'null') {
      final parsed = DateTime.tryParse(timeStr);
      if (parsed != null) return parsed;
    }

    final dateStr = task.date.trim();
    if (dateStr.isNotEmpty &&
        dateStr != '-' &&
        timeStr.isNotEmpty &&
        timeStr != '-') {
      final combined = '$dateStr $timeStr';
      final parsedCombined = DateTime.tryParse(combined);
      if (parsedCombined != null) return parsedCombined;

      final formats = [
        'dd-MM-yyyy hh:mm a',
        'dd-MM-yyyy HH:mm:ss',
        'dd-MM-yyyy HH:mm',
        'dd/MM/yyyy hh:mm a',
        'dd/MM/yyyy HH:mm:ss',
        'dd/MM/yyyy HH:mm',
        'yyyy-MM-dd hh:mm a',
        'yyyy-MM-dd HH:mm:ss',
        'yyyy-MM-dd HH:mm',
      ];
      for (final fmt in formats) {
        try {
          return DateFormat(fmt).parse(combined);
        } catch (_) {}
      }
    }

    if (timeStr.isNotEmpty && timeStr != '-' && timeStr != 'null') {
      try {
        final parsedTime = DateFormat('hh:mm a').parse(timeStr);
        final now = DateTime.now();
        return DateTime.utc(now.year, now.month, now.day, parsedTime.hour,
            parsedTime.minute, parsedTime.second);
      } catch (_) {}
      try {
        final parsedTime = DateFormat('HH:mm:ss').parse(timeStr);
        final now = DateTime.now();
        return DateTime.utc(now.year, now.month, now.day, parsedTime.hour,
            parsedTime.minute, parsedTime.second);
      } catch (_) {}
      try {
        final parsedTime = DateFormat('HH:mm').parse(timeStr);
        final now = DateTime.now();
        return DateTime.utc(
            now.year, now.month, now.day, parsedTime.hour, parsedTime.minute);
      } catch (_) {}
    }

    final dateTs = int.tryParse(dateStr);
    if (dateTs != null && dateStr.length >= 10) {
      return dateStr.length == 10
          ? DateTime.fromMillisecondsSinceEpoch(dateTs * 1000, isUtc: true)
          : DateTime.fromMillisecondsSinceEpoch(dateTs, isUtc: true);
    }

    if (dateStr.isNotEmpty && dateStr != '-' && dateStr != 'null') {
      final parsedDate = DateTime.tryParse(dateStr);
      if (parsedDate != null) return parsedDate;
      try {
        return DateFormat('dd-MM-yyyy').parse(dateStr);
      } catch (_) {}
      try {
        return DateFormat('dd/MM/yyyy').parse(dateStr);
      } catch (_) {}
    }

    return null;
  }
  // String _getDeliveryDate(ActivityModel task) {
  //   switch (task.callType.toUpperCase()) {
  //     case 'PHONEORDER':
  //       return task.phoneOrderDeliveryDate.isNotEmpty
  //           ? task.phoneOrderDeliveryDate
  //           : 'Not specified';
  //     case 'NEW CUSTOMER':
  //     case 'NEW_CONNECTION':
  //       return task.deliveryDate.isNotEmpty
  //           ? task.deliveryDate
  //           : 'Not specified';
  //     case 'SHIFT_LOCATION':
  //       return task.shiftedDate.isNotEmpty
  //           ? task.shiftedDate
  //           : 'Not specified';
  //     default:
  //       return 'N/A';
  //   }
  // }

  String _getUrgentOrderStatus(ActivityModel task) {
    switch (task.callType.toUpperCase()) {
      case 'PHONEORDER':
        return task.urgentOrder ? 'Yes' : 'No';
      default:
        return 'N/A';
    }
  }

  String _getPaymentType(ActivityModel task) {
    switch (task.callType.toUpperCase()) {
      case 'PHONEORDER':
      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
        return task.paymentType.isNotEmpty ? task.paymentType : 'Not specified';
      default:
        return 'N/A';
    }
  }

  String _getAgentName(ActivityModel task) {
    return task.agentName.isNotEmpty ? task.agentName : 'Unassigned';
  }

  Widget _buildCustomerDetailsCard(ActivityModel task, BuildContext context) {
    String callType = _getCallTypeDisplayName(task.callType);
    print(callType);
    print("callTypecallTypecallTypecallType");

    switch (callType) {
      case 'Phone Orders':
        return _buildPhoneOrderCustomerDetails(task);
      case 'On Vacation':
        return _buildPhoneOrderCustomerDetails(task);

      case 'Tickets Raised':
        return _buildTicketCustomerDetails(task);

      case 'Location Shifted':
        return _buildLocationShiftedCustomerDetails(task);

      case 'Return Product':
        return _buildReturnProductCustomerDetails(task);

      case 'Service Request':
        return _buildServiceRequestCustomerDetails(task);

      case 'New Customer':
        return _buildNewCustomerCustomerDetails(task);

      case 'Existing Customer':
        return _buildExistingCustomerCustomerDetails(task);

      case 'New Connection':
        return _buildNewConnectionCustomerDetails(task);

      case 'Other':
        return _buildOtherCustomerDetails(task);

      case 'Call Back':
        return _buildCallBackCustomerDetails(task);

      case 'All':
      case 'Assigned to Call Centre':
        return _buildGenericCustomerDetails(task);

      default:
        return _buildGenericCustomerDetails(task);
    }
  }

  // Phone Orders Customer Details
  Widget _buildPhoneOrderCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.customerRegion)),
            Expanded(child: _buildDetailItem('Route', task.customerRoute)),
            Expanded(child: _buildDetailItem('Location', task.location)),
            Expanded(
                child:
                    _buildDetailItem('Customer Type', task.customerCategory)),
            Expanded(
                child: _buildDetailItem('Customer Name', task.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, DSR Bottles
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', task.customerId)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem(
                    'Service Day', task.deliveryDay.toString())),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', task.customerDsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.customerBuildingName)),
          ],
        ),
        const SizedBox(height: 12),

        // Third Row
        Row(
          children: [
            Expanded(
                child:
                    _buildDetailItem('Building Number', task.buildingNumber)),
            Expanded(
                child: _buildDetailItem('Floor Number', task.customerFloorNo)),
            Expanded(
                child: _buildDetailItem('Room Number', task.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  // Tickets Raised Customer Details
  Widget _buildTicketCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.customerRegion)),
            Expanded(child: _buildDetailItem('Route', task.customerRoute)),
            Expanded(child: _buildDetailItem('Location', task.location)),
            Expanded(
                child:
                    _buildDetailItem('Customer Type', task.customerCategory)),
            Expanded(
                child: _buildDetailItem('Customer Name', task.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Location
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', task.customerId)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.customerMainPhoneNumber)),
            Expanded(child: _buildDetailItem('Service Day', task.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', task.customerDsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.customerBuildingName)),
          ],
        ),

        const SizedBox(height: 12),

        // Third Row
        Row(
          children: [
            Expanded(
                child:
                    _buildDetailItem('Building Number', task.buildingNumber)),
            Expanded(
                child: _buildDetailItem('Floor Number', task.customerFloorNo)),
            Expanded(
                child: _buildDetailItem('Room Number', task.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            // const Expanded(child: SizedBox()),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  // Location Shifted Customer Details
  Widget _buildLocationShiftedCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Current Region, Current Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.customerRegion)),
            Expanded(child: _buildDetailItem('Route', task.customerRoute)),
            Expanded(child: _buildDetailItem('Location', task.location)),
            Expanded(
                child:
                    _buildDetailItem('Customer Type', task.customerCategory)),
            Expanded(
                child: _buildDetailItem('Customer Name', task.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Current Building, Current Floor, Current Room, DSR Bottles
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', task.customerId)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.customerMainPhoneNumber)),
            Expanded(child: _buildDetailItem('Service Day', task.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', task.customerDsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.customerBuildingName)),
          ],
        ),

        const SizedBox(height: 12),

        // Third Row
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Floor Number', task.customerFloorNo)),
            Expanded(
                child: _buildDetailItem('Room Number', task.customerRoomNo)),
            Expanded(
                child:
                    _buildDetailItem('Building Number', task.buildingNumber)),
            // const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  // Return Product Customer Details
  Widget _buildReturnProductCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.customerRegion)),
            Expanded(child: _buildDetailItem('Route', task.customerRoute)),
            Expanded(child: _buildDetailItem('Location', task.location)),
            Expanded(
                child:
                    _buildDetailItem('Customer Type', task.customerCategory)),
            Expanded(
                child: _buildDetailItem('Customer Name', task.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Delivery Day
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', task.customerId)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.customerMainPhoneNumber)),
            Expanded(
                child:
                    _buildDetailItem('Service Day', task.customerDeliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', task.customerDsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.customerBuildingName)),
          ],
        ),

        const SizedBox(height: 12),

        // Third Row
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Floor Number', task.customerFloorNo)),
            Expanded(
                child: _buildDetailItem('Room Number', task.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),

        const SizedBox(height: 12),
      ],
    );
  }

  // Service Request Customer Details
  Widget _buildServiceRequestCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.customerRegion)),
            Expanded(child: _buildDetailItem('Route', task.customerRoute)),
            Expanded(child: _buildDetailItem('Location', task.location)),
            Expanded(
                child:
                    _buildDetailItem('Customer Type', task.customerCategory)),
            Expanded(
                child: _buildDetailItem('Customer Name', task.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Location
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', task.customerId)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.customerMainPhoneNumber)),
            Expanded(child: _buildDetailItem('Service Day', task.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', task.customerDsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.customerBuildingName)),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Floor Number', task.customerFloorNo)),
            Expanded(
                child: _buildDetailItem('Room Number', task.customerRoomNo)),
            Expanded(
                child:
                    _buildDetailItem('Building Number', task.buildingNumber)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  // New Customer Details
  Widget _buildNewCustomerCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Region, Route, Customer Type, Customer Name, Mobile Number
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.customerRegion)),
            Expanded(child: _buildDetailItem('Route', task.customerRoute)),
            Expanded(child: _buildDetailItem('Location', task.location)),
            Expanded(
                child:
                    _buildDetailItem('Customer Type', task.customerCategory)),
            Expanded(
                child: _buildDetailItem('Customer Name', task.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Building Name, Floor, Room, Location, Street Name
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.customerMainPhoneNumber)),
            Expanded(
                child:
                    _buildDetailItem('WhatsApp Number', task.customerWhatsapp)),
            Expanded(child: _buildDetailItem('Service Day', task.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'Required Bottles', task.requiredBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.customerBuildingName)),
          ],
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
                child:
                    _buildDetailItem('Building Number', task.buildingNumber)),
            Expanded(
                child: _buildDetailItem('Floor Number', task.customerFloorNo)),
            Expanded(
                child: _buildDetailItem('Room Number', task.customerRoomNo)),
            Expanded(
                child: _buildDetailItem(
                    'Building Location', task.buildingLocation)),
            Expanded(child: _buildDetailItem('Street Name', task.streetName)),
          ],
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', task.email)),
            Expanded(
                child: _buildDetailItem(
                    'Current Consumption', task.weeklyConsumption.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Current Amount',
                    task.customerPrice != 0
                        ? '${task.customerPrice} AED'
                        : 'N/A')),
            Expanded(child: _buildDetailItem('DND Status', task.dndStatus)),
            Expanded(
                child:
                    _buildDetailItem('Current Supplier', task.currentSupplier)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildDetailItem('Remarks', task.remarks)),
            Expanded(
                child: _buildDetailItem('Added Agent', _getAgentName(task))),
            Expanded(
                child: _buildDetailItem('Attending by', _getSafeString(task.attentingBy))),
            Expanded(
                child: _buildDetailItem('Booking Date', _getBookingDate(task))),
            Expanded(
                child: _buildDetailItem('Booking Time', _getBookingTime(task))),
            Expanded(
                child: _buildDetailItem('Effective date', getEffectiveDateTime(task))),
          ],
        ),
        const SizedBox(height: 12),

        if (task.productModel.isNotEmpty) ...[
          const Divider(height: 24),
          Text(
            'PRODUCTS',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 16),
          // Loop through products and build rows
          ...List.generate((task.productModel.length / 2).ceil(), (index) {
            final firstProductIndex = index * 2;
            final secondProductIndex = firstProductIndex + 1;
            final hasSecond = secondProductIndex < task.productModel.length;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildDetailItem(
                      'Name',
                      task.productModel[firstProductIndex].productName,
                    ),
                  ),
                  Expanded(
                    child: _buildDetailItem(
                      'Qty.',
                      task.productModel[firstProductIndex].quantity.toString(),
                    ),
                  ),
                  if (hasSecond) ...[
                    Expanded(
                      child: _buildDetailItem(
                        'Name',
                        task.productModel[secondProductIndex].productName,
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        'Qty.',
                        task.productModel[secondProductIndex].quantity.toString(),
                      ),
                    ),
                  ] else ...[
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                  ],
                  const Expanded(child: SizedBox()), // 5th column space to match layout alignment
                ],
              ),
            );
          }),
        ],
      ],
    );
  }

  // Existing Customer Details
  Widget _buildExistingCustomerCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Region, Route, Customer Type, Customer Name, Mobile Number
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.customerRegion)),
            Expanded(child: _buildDetailItem('Route', task.customerRoute)),
            Expanded(child: _buildDetailItem('Location', task.location)),
            Expanded(
                child:
                    _buildDetailItem('Customer Type', task.customerCategory)),
            Expanded(
                child: _buildDetailItem('Customer Name', task.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Customer ID, Mobile Number, Building Name, Floor, Room
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', task.customerId)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem('Service Day', task.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', task.dsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.customerBuildingName)),
          ],
        ),
        const SizedBox(height: 12),

        // Third Row: Building Number, Floor, Room
        Row(
          children: [
            Expanded(
                child:
                    _buildDetailItem('Building Number', task.buildingNumber)),
            Expanded(
                child: _buildDetailItem('Floor Number', task.customerFloorNo)),
            Expanded(
                child: _buildDetailItem('Room Number', task.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
        const SizedBox(height: 12),

        // Fourth Row: Assigned to, Booking Agent, Booking Date, Effective date, Accepted Status, Accepted Date
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Assigned to', _getSafeString(task.assignedTo))),
            Expanded(
                child: _buildDetailItem('Booking Agent', _getAgentName(task))),
            Expanded(
                child: _buildDetailItem('Booking Date', _getBookingDate(task))),
            Expanded(
                child: _buildDetailItem('Effective date', getEffectiveDateTime(task))),
            Expanded(
                child: _buildDetailItem(
                    'Accepted Status', _getSafeString(task.acknowledgmentStatus))),
            Expanded(
                child: _buildDetailItem(
                    'Accepted Date', _formatActivityDateTime(task.acknowledgedAt))),
          ],
        ),
        const SizedBox(height: 12),

        if (task.productModel.isNotEmpty) ...[
          const Divider(height: 24),
          Text(
            'PRODUCTS',
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 16),
          // Loop through products and build rows
          ...List.generate((task.productModel.length / 2).ceil(), (index) {
            final firstProductIndex = index * 2;
            final secondProductIndex = firstProductIndex + 1;
            final hasSecond = secondProductIndex < task.productModel.length;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildDetailItem(
                      'Name',
                      task.productModel[firstProductIndex].productName,
                    ),
                  ),
                  Expanded(
                    child: _buildDetailItem(
                      'Qty.',
                      task.productModel[firstProductIndex].quantity.toString(),
                    ),
                  ),
                  if (hasSecond) ...[
                    Expanded(
                      child: _buildDetailItem(
                        'Name',
                        task.productModel[secondProductIndex].productName,
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        'Qty.',
                        task.productModel[secondProductIndex].quantity.toString(),
                      ),
                    ),
                  ] else ...[
                    const Expanded(child: SizedBox()),
                    const Expanded(child: SizedBox()),
                  ],
                  const Expanded(child: SizedBox()), // 5th column space
                ],
              ),
            );
          }),
        ],
      ],
    );
  }

  // New Connection Customer Details
  Widget _buildNewConnectionCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.addedByRegion)),
            Expanded(child: _buildDetailItem('Route', task.addedByRoute)),
            Expanded(
                child: _buildDetailItem(
                    'Location', task.addedCustomerBuildingLocation)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Type', task.addedByCustomerType)),
            Expanded(
                child: _buildDetailItem(
                    'Customer Name', task.addedByCustomerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, DSR Bottles
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Customer ID', task.addedCustomerID)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.addedCustomerMobileNumber)),
            Expanded(
                child: _buildDetailItem(
                    'Service Day', task.addedCustomerDeliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', task.addedCustomerDsr.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.addedByBuildingName)),
          ],
        ),
        const SizedBox(height: 12),

        // Third Row
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Building Number', task.addedByBuildingNumber)),
            Expanded(
                child: _buildDetailItem(
                    'Floor Number', task.addedCustomerFloorNumber)),
            Expanded(
                child: _buildDetailItem(
                    'Room Number', task.addedCustomerRoomNumber)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            // Expanded(child: SizedBox()),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  // Other Call Type Customer Details
  Widget _buildOtherCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.customerRegion)),
            Expanded(child: _buildDetailItem('Route', task.customerRoute)),
            Expanded(child: _buildDetailItem('Location', task.location)),
            Expanded(
                child:
                    _buildDetailItem('Customer Type', task.customerCategory)),
            Expanded(
                child: _buildDetailItem('Customer Name', task.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Location
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', task.customerId)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.customerMainPhoneNumber)),
            Expanded(child: _buildDetailItem('Service Day', task.deliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', task.customerDsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.customerBuildingName)),
            // Expanded(child: _buildDetailItem('Location', task.location)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Location
        Row(
          children: [
            Expanded(
                child:
                    _buildDetailItem('Building Number', task.buildingNumber)),
            Expanded(
                child: _buildDetailItem('Floor Number', task.customerFloorNo)),
            Expanded(
                child: _buildDetailItem('Room Number', task.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  // Call Back Customer Details
  Widget _buildCallBackCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.customerRegion)),
            Expanded(child: _buildDetailItem('Route', task.customerRoute)),
            Expanded(child: _buildDetailItem('Location', task.location)),
            Expanded(
                child:
                    _buildDetailItem('Customer Type', task.customerCategory)),
            Expanded(
                child: _buildDetailItem('Customer Name', task.customerName)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, DSR Bottles
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', task.customerId)),
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.customerMainPhoneNumber)),
            Expanded(
                child:
                    _buildDetailItem('Service Day', task.customerDeliveryDay)),
            Expanded(
                child: _buildDetailItem(
                    'DSR Bottles', task.customerDsrBottles.toString())),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.customerBuildingName)),
          ],
        ),

        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, DSR Bottles
        Row(
          children: [
            Expanded(
                child: _buildDetailItem('Floor Number', task.customerFloorNo)),
            Expanded(
                child: _buildDetailItem('Room Number', task.customerRoomNo)),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  // Generic Customer Details (fallback for All, Assigned to Call Centre, etc.)
  Widget _buildGenericCustomerDetails(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 16),

        // First Row: Region, Route, Customer Type, Customer Name, Customer ID
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', task.customerRegion)),
            Expanded(child: _buildDetailItem('Route', task.customerRoute)),
            Expanded(
                child:
                    _buildDetailItem('Customer Type', task.customerCategory)),
            Expanded(
                child: _buildDetailItem('Customer Name', task.customerName)),
            Expanded(child: _buildDetailItem('Customer ID', task.customerId)),
          ],
        ),
        const SizedBox(height: 12),

        // Second Row: Mobile Number, Building Name, Floor, Room, Location
        Row(
          children: [
            Expanded(
                child: _buildDetailItem(
                    'Mobile Number', task.customerMainPhoneNumber)),
            Expanded(
                child: _buildDetailItem(
                    'Building Name', task.customerBuildingName)),
            Expanded(
                child: _buildDetailItem('Floor Number', task.customerFloorNo)),
            Expanded(
                child: _buildDetailItem('Room Number', task.customerRoomNo)),
            Expanded(child: _buildDetailItem('Location', task.location)),
          ],
        ),
      ],
    );
  }

  // Helper method to get display name for call type
  String _getCallTypeDisplayName(String callType) {
    switch (callType.toUpperCase()) {
      case 'PHONEORDER':
        return 'Phone Orders';
      case 'TICKET':
        return 'Tickets Raised';
      case 'SHIFT_LOCATION':
        return 'Location Shifted';
      case 'PRODUCT RETURN':
        return 'Return Product';
      case 'SERVICE_REQUEST':
        return 'Service Request';
      case 'NEW CUSTOMER':
        return 'New Customer';
      case 'EXISTING CUSTOMER':
        return 'Existing Customer';
      case 'NEW_CONNECTION':
        return 'New Connection';
      case 'OTHERCALL':
        return 'Other';
      case 'CALL_BACK':
        return 'Call Back';
      case 'MARK VACATION':
      case 'ON VACATION':
      case 'VACATION':
        return 'On Vacation';
      default:
        return callType;
    }
  }

  // Helper method to safely get string values
  String _getSafeString(String? value) {
    if (value == null ||
        value.isEmpty ||
        value.trim() == '-' ||
        value.trim() == '') {
      return 'N/A';
    }
    return value;
  }

  String _getSafeStringFromList(List<String>? list) {
    if (list == null || list.isEmpty) {
      return 'N/A';
    }

    final validItems =
        list.where((e) => e.trim().isNotEmpty && e.trim() != '-').toList();

    if (validItems.isEmpty) {
      return 'N/A';
    }

    return validItems.join(', ');
  }

  // Build call type specific details
  List<Widget> _buildCallTypeSpecificDetails(ActivityModel task) {
    List<Widget> additionalRows = [];

    switch (task.callType.toUpperCase()) {
      case 'TICKET':
        additionalRows.addAll(_buildTicketSpecificDetails(task));
        break;
      case 'SHIFT_LOCATION':
        additionalRows.addAll(_buildLocationShiftDetails(task));
        break;
      case 'SERVICE_REQUEST':
        additionalRows.addAll(_buildServiceRequestDetails(task));
        break;
      case 'PRODUCT RETURN':
        additionalRows.addAll(_buildProductReturnDetails(task));
        break;
      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
        additionalRows.addAll(_buildNewCustomerDetails(task));
        break;
    }

    return additionalRows;
  }

  List<Widget> _buildTicketSpecificDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(
              child: _buildDetailItem(
                  'Main Issue', _getSafeString(task.mainIssue))),
          Expanded(
              child:
                  _buildDetailItem('Sub Issue', _getSafeString(task.subIssue))),
          Expanded(
              child: _buildDetailItem(
                  'Sub Detail Issue', _getSafeString(task.subDetailIssue))),
          Expanded(
              child: _buildDetailItem(
                  'Complaint Status', _getSafeString(task.complaintStatus))),
          Expanded(
              child: _buildDetailItem(
                  'Assigned To', _getSafeString(task.assignedTo))),
        ],
      ),
    ];
  }

  List<Widget> _buildLocationShiftDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      const Row(
        children: [
          // Expanded(child: _buildDetailItem('Shift Date', _getSafeString(task.shiftedDate))),
          // Expanded(child: _buildDetailItem('New Region', _getSafeString(task.shiftedRegion))),
          // Expanded(child: _buildDetailItem('New Route', _getSafeString(task.shiftedRoute))),
          // Expanded(child: _buildDetailItem('New Building', _getSafeString(task.shiftedBuildingName))),
          // Expanded(child: _buildDetailItem('Shift Status', _getSafeString(task.shiftedStatus))),
        ],
      ),
      const SizedBox(height: 16),
      const Row(
        children: [
          // Expanded(child: _buildDetailItem('New Floor', _getSafeString(task.shiftedFloor))),
          // Expanded(child: _buildDetailItem('New Room', _getSafeString(task.shiftedRoomNo))),
          // Expanded(child: _buildDetailItem('New Street', _getSafeString(task.shiftedStreet))),
          // Expanded(child: _buildDetailItem('New Landmark', _getSafeString(task.shiftedLandmark))),
          Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  List<Widget> _buildServiceRequestDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(
              child: _buildDetailItem('Issue', _getSafeString(task.issue))),
          Expanded(
              child: _buildDetailItem(
                  'Complaint Brief', _getSafeString(task.complaintBrief))),
          Expanded(
              child: _buildDetailItem(
                  'Assigned To', _getSafeString(task.assignedTo))),
          Expanded(
              child: _buildDetailItem(
                  'Status', _getSafeString(task.customerStatus))),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  List<Widget> _buildProductReturnDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      const Row(
        children: [
          // Expanded(child: _buildDetailItem('Return Status', _getSafeString(task.returnStatus))),
          // Expanded(child: _buildDetailItem('Return Date', task.returnDate?.toString().split(' ')[0] ?? 'N/A')),
          // Expanded(child: _buildDetailItem('Assigned Route', _getSafeString(task.assignedRoute))),
          // Expanded(child: _buildDetailItem('Remarks', _getSafeString(task.remarks))),
          Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  List<Widget> _buildNewCustomerDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      const Row(
        children: [
          // Expanded(child: _buildDetailI/tem('Required Bottles', task.requiredBottles.toString())),
          // Expanded(child: _buildDetailItem('Customer DSR Bottles', task.customerDsrBottles.toString())),
          // Expanded(child: _buildDetailItem('New Region', _getSafeString(task.newRegion))),
          // Expanded(child: _buildDetailItem('New Route', _getSafeString(task.newRoute))),
          // Expanded(child: _buildDetailItem('New Customer Type', _getSafeString(task.newCustomerCategory))),
        ],
      ),
      const SizedBox(height: 16),
      const Row(
        children: [
          // Expanded(child: _buildDetailItem('New Building Name', _getSafeString(task.newBuildingName))),
          // Expanded(child: _buildDetailItem('New Customer Name', _getSafeString(task.newCustomerName))),
          // Expanded(child: _buildDetailItem('Added By Region', _getSafeString(task.addedByRegion))),
          // Expanded(child: _buildDetailItem('Added By Route', _getSafeString(task.addedByRoute))),
          // const Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  Widget _buildDetailItem(String label, dynamic value,
      {bool isClickable = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              color: black5454,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value is List
                ? _getSafeListAsString(value).toShortDays()
                : value.toString().isNotEmpty
                    ? value.toString().toShortDays()
                    : '-',
            style: GoogleFonts.poppins(
              color: isClickable ? const Color(0xff008ED0) : black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
              decoration:
                  isClickable ? TextDecoration.underline : TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }

  // Image viewer method
  void _showImageViewer(
      BuildContext context, Uint8List imageBytes, String ticketId) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.9,
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            child: Stack(
              children: [
                // Image container
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: InteractiveViewer(
                      panEnabled: true,
                      boundaryMargin: const EdgeInsets.all(20),
                      minScale: 0.5,
                      maxScale: 4.0,
                      child: Image.memory(
                        imageBytes,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 400,
                            height: 300,
                            color: Colors.grey[200],
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.error_outline,
                                  size: 64,
                                  color: Colors.grey[400],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Failed to load image',
                                  style: GoogleFonts.poppins(
                                    color: Colors.grey[600],
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),

                // Close button
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 24,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ),

                // Ticket ID overlay
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'Ticket ID: $ticketId',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

Future<void> handleSearch(
  BuildContext context,
  String searchText,
  CustomerCareWebMainProvider carePro,
  ActivityLogsProvider activityLogPro,
  CustomerDetailsProvider customerPro,
  SalesExecutiveProvider salesProvider,
) async {
  print("handleSearch called with input: $searchText");
  if (searchText.isNotEmpty) {
    print("Starting search process");
    carePro.tempCustomerMessageController.clear();
    carePro.messageSavedBool = false;
    carePro.messageController.clear();
    carePro.notifyListeners();

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return Center(
            child: Image.asset(
              'assets/loading-ezgif.com-gif-to-webp-converter.webp',
              height: 300,
              width: 300,
            ),
          );
        },
      );
      var customers =
          await carePro.fetchCustomerDetailsNewStructure(searchText, context);
      print(customers);
      print("Customers fetched: $customers");
      if (customers != null && customers.isNotEmpty) {
        String? customerStatus =
            customers.first['CUSTOMER_STATUS']?.toString() ?? '-';
        String? region = customers.first['REGION']?.toString() ?? '-';
        String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-';
        String? routeID = (customers.first['ROUTE_ID'] != null &&
                customers.first['ROUTE_ID'].toString().isNotEmpty)
            ? customers.first['ROUTE_ID'].toString()
            : customers.first['ROUTE_NUMBER']?.toString() ?? '-';
        String? routNumber = customers.first['ROUTE_NUMBER']?.toString() ?? '-';
        String? customerPrice =
            customers.first['CUSTOMER_PRICE']?.toString() ?? '-';

        // String? customerPrice = customers.first['CUSTOMER_PRICE']?.toString() ?? '0';
        int? customerDsrBottles = customers.first['DSR_BOTTLES'] ?? 0;
        // String? cusID = customers.first['CUSTOMER_ID']?.toString() ?? '-';

        await carePro.setCustomerID(
          customerStatus,
          cusID,
          context,
          region.isNotEmpty ? region : '-', // Simplified ternary
          routeID.isNotEmpty ? routeID : '-', // Simplified ternary
          routNumber.isNotEmpty ? routNumber : '-', // Simplified ternary
          customerPrice.isNotEmpty ? customerPrice : '0', // Simplified ternary
          (customerDsrBottles != null ? customerDsrBottles ?? 0 : 0),
        );

        print("Customer ID set: ${activityLogPro.selectedCustomerID}");
        print("Customer ID set: ${activityLogPro.selectedCustomerRouteId}");
        // carePro.fetchConsumptionHistory(activityLogPro.selectedCustomerID);
        carePro.fetchLast3ConsumptionHistory(activityLogPro.selectedCustomerID);
        carePro.fetchAllConsumptionHistory(activityLogPro.selectedCustomerID);
        carePro.getGreetingMessage();
        carePro.getAllProducts(region, customerPrice);
        carePro.getCoupenProducts(region);

        activityLogPro.applyInitalActivityLogs("");
        activityLogPro
            .fetchLastThreeActivityLogs(activityLogPro.selectedCustomerID);
        activityLogPro.getUserName();
        // Safely fetch pet bottles & accessories using customer's actual region
        String activeRegion = (region != '-' && region.isNotEmpty)
            ? region
            : (carePro.regionList.isNotEmpty ? carePro.regionList.first.regionName : 'Dubai');
        salesProvider
            .fetchPetBottlesAndAccessories(activeRegion);
        salesProvider
            .weeklyAverageConsumption(activityLogPro.selectedCustomerID);

        await customerPro
            .loadInHandProductData(activityLogPro.selectedCustomerID);
        print("Navigating to ExistingCustomer_Details");
        print(activityLogPro.selectedCustomerRegion);

        if (context.mounted) {
          Navigator.of(context).pop(); // Close loading dialog
          callNext(
            ExistingCustomer_Details(
              customer: activityLogPro.selectedCustomerID,
              region: activityLogPro.selectedCustomerRegion,
              customers: customers,
              from: "Customer Care",
            ),
            context,
          );
        }
        // callNext(
        //   ExistingCustomer_Details(
        //     customer: activityLogPro.selectedCustomerID,
        //     region: activityLogPro.selectedCustomerRegion,
        //     customers: customers,
        //     from: "Customer Care",
        //   ),
        //   context,
        // );
      } else {
        print("No customers found or fetch failed");
        if (context.mounted) {
          Navigator.of(context).pop(); // Close loading dialog
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.red,
              content: Text('No customers found for the provided data.'),
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (error) {
      print("Error in handleSearch: $error");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Error: $error'),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  } else {
    print("Search input is empty");
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.red,
        content: Text('Please enter a valid phone number or customer ID.'),
        duration: Duration(seconds: 3),
      ),
    );
  }
  // Re-request focus after search
}

String _getSafeListAsString(List<dynamic>? values) {
  if (values == null || values.isEmpty) {
    return 'N/A';
  }

  final filtered = values
      .where((e) =>
          e != null &&
          e.toString().trim().isNotEmpty &&
          e.toString().trim() != '-')
      .map((e) => e.toString().trim().toLowerCase())
      .toList();

  if (filtered.isEmpty) {
    return 'N/A';
  }

  return filtered.join(', ');
}