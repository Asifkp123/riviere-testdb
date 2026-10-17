import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/myColors.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';
import '../../Controllers/pendingTaskProviderNew.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../modalClass/activityModel.dart';
import 'pending_tasks_new_dashboard.dart';


///description widget
class PendingTaskCallTypeDescription extends StatelessWidget {

  const PendingTaskCallTypeDescription({
    super.key,

  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: screenWidth/1.08,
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
                                Icon(Icons.inbox_outlined, size: 64,
                                    color: Colors.grey),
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
                          itemCount: pendingTasksProvider.pendingTaskList
                              .length,
                          itemBuilder: (context, index) {
                            // Get the actual pending tasks from the PendingTasksProvider
                            final task = pendingTasksProvider
                                .pendingTaskList[index];
                            final isSelected = index == val.selectedTaskIndex;

                            return InkWell(
                              onTap: () {
                                val.selectTask(index);
                              },
                              child: Builder(
                                builder: (context) {
                                  final String cStatus = task.correspondedStatus.trim().toUpperCase();
                                  final bool isCancelled = cStatus == 'CANCELLED';
                                  final String cancelledByStr = (task.cancelledByName.isNotEmpty && task.cancelledByName != '-')
                                      ? task.cancelledByName
                                      : 'Customer Care';
                                  final String cancelReason = task.cancellationReason.trim();
                                  return Container(
                                  height: isCancelled ? null : 140,
                                  decoration: BoxDecoration(
                                      color: isCancelled
                                          ? (isSelected ? const Color(0xFFFFCDD2) : const Color(0xFFFFF5F5))
                                          : (isSelected ? stockblue : clFFFFFF),
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                          color: isCancelled
                                              ? const Color(0xFFEF9A9A)
                                              : (isSelected ? blue008E : clFFFFFF),
                                          width: isCancelled ? 1.2 : 1.0,
                                      )
                                  ),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 14, horizontal: 10),
                                margin: const EdgeInsets.only(bottom: 10,),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Task Icon
                                    Container(
                                      width: 40,
                                      height: 40,
                                      margin: const EdgeInsets.only(right: 12),
                                      decoration: BoxDecoration(
                                        color: val.getColorForCallType(task.callType,task).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: ColorFiltered(
                                          colorFilter: ColorFilter.mode(
                                            val.getColorForCallType(task.callType,task),
                                            BlendMode.srcIn,
                                          ),
                                          child: Image.asset(
                                            val.getIconForCallType(task.callType,task),
                                            width: 24,
                                            height: 24,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Icon(
                                                Icons.help_outline,
                                                size: 24,
                                                color: isSelected
                                                    ? Colors.white
                                                    : val.getColorForCallType(task.callType,task),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Task Content
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            (task.customerMessage?.isNotEmpty == true)
                                                ? task.customerMessage!
                                                : "No message available",
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 15,
                                            ),
                                          ),
                                          const SizedBox(height: 15),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment
                                                .start,
                                            crossAxisAlignment: CrossAxisAlignment
                                                .start,
                                            children: [
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment
                                                    .start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment
                                                        .spaceBetween,
                                                    children: [
                                                       Text("#${task.orderNumber}",
                                                        style: GoogleFonts.poppins(
                                                          color: black5454,
                                                          fontWeight: FontWeight
                                                              .w400,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 30),
                                                      Text(task.callType,
                                                        style: GoogleFonts.poppins(
                                                          color: black5454,
                                                          fontWeight: FontWeight
                                                              .w400,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      const Icon(
                                                          Icons.calendar_month,
                                                          color: black5454,
                                                          size: 14),
                                                      Text(task.date,
                                                        style: GoogleFonts.poppins(
                                                          color: black5454,
                                                          fontWeight: FontWeight
                                                              .w400,
                                                          fontSize: 12,
                                                        ),
                                                      ),

                                                      const Icon(
                                                          Icons.access_time_rounded,
                                                          color: black5454, size: 14),
                                                      Text(getCancelledDisplayTime(task),
                                                        style: GoogleFonts.poppins(
                                                          color: black5454,
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: 12,
                                                        ),
                                                      ),

                                                    ],
                                                  ),

                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment
                                                        .spaceEvenly,
                                                    children: [
                                                      const Icon(Icons.person_outline,
                                                          color: black5454, size: 14),
                                                      Text(
                                                        (task.agentName?.isNotEmpty ==
                                                            true)
                                                            ? task.agentName!
                                                            : "Unassigned",
                                                        style: GoogleFonts.poppins(
                                                          color: black5454,
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 30),

                                                    ],
                                                  ),

                                                  // Cancelled info
                                                  if (isCancelled) ...[
                                                    const SizedBox(height: 6),
                                                    Row(
                                                      children: [
                                                        const Icon(Icons.cancel_outlined, size: 12, color: Color(0xFFC62828)),
                                                        const SizedBox(width: 4),
                                                        Flexible(
                                                          child: Text(
                                                            'By $cancelledByStr',
                                                            overflow: TextOverflow.ellipsis,
                                                            style: GoogleFonts.poppins(
                                                              color: const Color(0xFFC62828),
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 11,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    if (cancelReason.isNotEmpty) ...[
                                                      const SizedBox(height: 2),
                                                      Row(
                                                        children: [
                                                          const SizedBox(width: 16),
                                                          Flexible(
                                                            child: Text(
                                                              cancelReason,
                                                              overflow: TextOverflow.ellipsis,
                                                              maxLines: 2,
                                                              style: GoogleFonts.poppins(
                                                                color: const Color(0xFFC62828),
                                                                fontWeight: FontWeight.w400,
                                                                fontSize: 11,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ],
                                                ],
                                              ),
                                              const SizedBox(width: 50),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                                },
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
              child: Consumer<PendingTaskProviderNew>(
                builder: (context11, val, child) {
                  return Container(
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

                        if (val.selectedTaskIndex < 0 || val.selectedTaskIndex >= pendingTasksProvider.pendingTaskList.length) {
                          return const Center(
                            child: Text(
                              "Select a task to view details",
                              style: TextStyle(color: Colors.grey),
                            ),
                          );
                        }

                        final selectedTask = pendingTasksProvider.pendingTaskList[val.selectedTaskIndex];
                        return SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Customer Message Section
                              _buildCustomerMessageCard(selectedTask),
                              const SizedBox(height: 10),
                              // Phone Order Details Section
                              _buildPhoneOrderDetailsCard(selectedTask,context),
                              const SizedBox(height: 16),
                              // Customer Details Section
                              _buildCustomerDetailsCard(selectedTask),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerMessageCard(ActivityModel task) {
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
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: taskProvider.getColorForCallType(task.callType,task).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        taskProvider.getColorForCallType(task.callType,task),
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        taskProvider.getIconForCallType(task.callType,task),
                        width: 20,
                        height: 20,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.help_outline,
                            color: taskProvider.getColorForCallType(task.callType,task),
                            size: 20,
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Customer Message',
                        style: GoogleFonts.poppins(
                          color:black5454,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    (task.customerMessage?.isNotEmpty == true) ? task.customerMessage! : "No message available",
                    style: GoogleFonts.poppins(
                      color:black1111,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Cancelled info banner in detail view
          Builder(builder: (context) {
            final bool isCancelled = task.correspondedStatus.trim().toUpperCase() == 'CANCELLED';
            if (!isCancelled) return const SizedBox.shrink();
            final String cancelledByStr = (task.cancelledByName.isNotEmpty && task.cancelledByName != '-')
                ? task.cancelledByName
                : 'Customer Care';
            final String cancelReason = task.cancellationReason.trim();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEBEE),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFEF9A9A)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.cancel_outlined, size: 16, color: Color(0xFFC62828)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Cancelled by $cancelledByStr',
                              style: GoogleFonts.poppins(
                                color: const Color(0xFFC62828),
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            if (cancelReason.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                cancelReason,
                                style: GoogleFonts.poppins(
                                  color: const Color(0xFFC62828),
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildPhoneOrderDetailsCard(ActivityModel task,BuildContext context) {
    print(task.callType.toUpperCase());
    print(task.phoneOrderDeliveryStatus.toUpperCase());
    print("task.callType.toUpperCase()");
    // Determine the appropriate title based on call type
    String title = _getOrderDetailsTitle(task.callType);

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
            title,
            style: GoogleFonts.poppins(
              color:black1111,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),

          // Handle different call types with different layouts
          if (task.callType.toUpperCase() == 'TICKET')
            _buildTicketDetailsLayout(task,context)
          else if (task.callType.toUpperCase() == 'SERVICE_REQUEST')
            _buildServiceRequestDetailsLayout(task,context)
          else if (task.callType.toUpperCase() == 'SHIFT_LOCATION')
              _buildShiftLocationDetailsLayout(task,context)
            else if (task.callType.toUpperCase() == 'PRODUCT RETURN')
                _buildReturnProductDetailsLayout(task,context)
              else if (task.callType.toUpperCase() == 'NEW_CONNECTION')
                  _buildNewConnectionDetailsLayout(task,context)
                else if (task.callType.toUpperCase() == 'NEW CUSTOMER' || task.callType.toUpperCase() == 'EXISTING CUSTOMER' || task.callType.toUpperCase() == 'EXISTING_CUSTOMER')
                  // _buildNewCustomerDetailsLayout(task,context)
                    const SizedBox(height: 0)
                  else if (task.callType.toUpperCase() == 'OTHERCALL')
                      _buildOtherCallDetailsLayout(task,context)
                    else if (task.callType.toUpperCase() == 'CALL BACK')
                        _buildCallBackDetailsLayout(task,context)
                      else if (task.callType.toUpperCase() == 'PHONEORDER' && task.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED')
                          _buildCancelledOrderDetailsLayout(task,context)
                        else if (task.callType.toUpperCase() == 'PHONEORDER' && task.phoneOrderDeliveryStatus.toUpperCase() == 'RESCHEDULED')
                            _buildRescheduledOrderDetailsLayout(task,context)
                          else
                            _buildOrderDetailsLayout(task),
        ],
      ),
    );
  }

  Widget _buildTicketDetailsLayout(ActivityModel task,BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ticket-specific details
        Row(
          children: [
            Expanded(child: _buildDetailItem('Complaint Category', _getSafeString(task.mainIssue))),
            Expanded(child: _buildDetailItem('Quality Type', _getSafeString(task.subIssue))),
            Expanded(child: _buildDetailItem('Water quality issue', _getSafeString(task.subDetailIssue))),
            Expanded(child: _buildDetailItem('Added Agent', _getAgentName(task))),
            if (task.completedBy.isNotEmpty)
              Expanded(child: _buildDetailItem('Completed by ', _getSafeString(task.completedBy))),
            if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
              Expanded(child: _buildDetailItem('Completion Remark', task.customerCareCompletionRemark)),
            Expanded(
              child: task.photo != null
                  ? InkWell(
                onTap: () => _showImageViewer(context, task.photo!, task.id),
                child: Container(
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      color: Color(0xffDBF3FF)
                  ),
                  width: 181,
                  height: 41,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.image,
                        color: Color(0xff2C3F9D),
                      ),
                      const SizedBox(width: 8),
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
            const SizedBox(width: 10),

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
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceRequestDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Service Request specific details
        Row(
          children: [
            Expanded(child: _buildDetailItem('Complaint Category', _getSafeString(task.mainIssue))),
            Expanded(child: _buildDetailItem('Added Agent', _getAgentName(task))),
            if (task.com.isNotEmpty)
              Expanded(child: _buildDetailItem('Completed by ', _getSafeString(task.completedBy))),
            if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
              Expanded(child: _buildDetailItem('Completion Remark', task.customerCareCompletionRemark)),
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
                      color: Color(0xffDBF3FF)
                  ),
                  width: 181,
                  height: 41,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.image,
                        color: Color(0xff2C3F9D),
                      ),
                      const SizedBox(width: 8),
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
            const SizedBox(width: 10),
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
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildShiftLocationDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Shifting Location Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Shifting Location Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            // First Row
            Row(
              children: [
                Expanded(child: _buildDetailItem('Region', _getSafeString(task.shiftedRegion))),
                Expanded(child: _buildDetailItem('Route', _getSafeString(task.shiftedRoute))),
                Expanded(child: _buildDetailItem('Building Location', _getSafeString(task.shiftingLocation))),
                Expanded(child: _buildDetailItem('Building Name', _getSafeString(task.shiftedBuildingName))),
                Expanded(child: _buildDetailItem('Floor Number', _getSafeString(task.shiftedFloor))),
              ],
            ),
            const SizedBox(height: 16),

            // Second Row
            Row(
              children: [
                Expanded(child: _buildDetailItem('Room Number', _getSafeString(task.shiftedRoomNo))),
                Expanded(child: _buildDetailItem('Bottles Carried During Shift', _getSafeString(task.dsrBottles))),
                Expanded(child: _buildDetailItem('Landmark', _getSafeString(task.shiftedLandmark))),
                Expanded(child: _buildDetailItem('Shifting Date', _getSafeString(task.shiftedDate))),
                Expanded(child: _buildDetailItem('Bottle needed in new location', '0')), // This might need to be mapped to a specific field
              ],
            ),
            const SizedBox(height: 16),

            // Third Row
            Row(
              children: [
                Expanded(child: _buildDetailItem('Added Agent', _getAgentName(task))),
                if (task.completedBy.isNotEmpty)
                  Expanded(child: _buildDetailItem('Completed by ', _getSafeString(task.completedBy))),
                if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
                  Expanded(child: _buildDetailItem('Completion Remark', task.customerCareCompletionRemark)),
                const Expanded(child: SizedBox()), // Empty space
                const Expanded(child: SizedBox()), // Empty space
                const Expanded(child: SizedBox()), // Empty space
                const Expanded(child: SizedBox()), // Empty space
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReturnProductDetailsLayout(ActivityModel task, BuildContext context) {
    return Row(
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
                _buildDetailItem('Return Date', _getReturnDate(task)),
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
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: Color(0xffDBF3FF)
                    ),
                    width: 181,
                    height: 41,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.image,
                          color: Color(0xff2C3F9D),
                        ),
                        const SizedBox(width: 8),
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

                const SizedBox(height: 16),
                _buildDetailItem('Added Agent', _getAgentName(task)),
                if (task.com.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: _buildDetailItem('Completed by ', _getSafeString(task.com)),
                  ),
                if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: _buildDetailItem('Completion Remark', task.customerCareCompletionRemark),
                  ),
              ],
            ),
          ),
        )
      ],
    );
  }

  List<Widget> _buildReturnProductRows(ActivityModel task) {
    List<Widget> rows = [];

    try {
      // Display return product data
      if (task.productReturnData != null) {
        print('Product return data: ${task.productReturnData}');

        // Handle five gallon bottle returns
        final fiveGallonData = task.productReturnData!['fiveGallonBottle'];
        if (fiveGallonData != null && fiveGallonData is Map) {
          // Check for 'return' field (as shown in database)
          final returnQuantity = fiveGallonData['return'];
          if (returnQuantity != null && returnQuantity > 0) {
            rows.add(_buildOrderRow('Five Gallon Bottle', returnQuantity.toString()));
          }
          // Also check for 'quantity' field (fallback)
          else {
            final quantity = fiveGallonData['quantity'];
            if (quantity != null && quantity > 0) {
              rows.add(_buildOrderRow('Five Gallon Bottle', quantity.toString()));
            }
          }
        }

        // Handle other product returns
        final products = task.productReturnData!['products'];
        if (products != null && products is Map) {
          products.forEach((productName, productData) {
            if (productData is Map) {
              // Check for 'return' field (as shown in database)
              final returnQuantity = productData['return'];
              if (returnQuantity != null && returnQuantity > 0) {
                rows.add(_buildOrderRow(
                  productName.toString(),
                  returnQuantity.toString(),
                ));
              }
              // Also check for 'quantity' field (fallback)
              else {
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
        // Fallback to individual product fields if productReturnData is empty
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
          rows.add(_buildOrderRow('Hot & Cool Dispenser', task.hotcoolDispenser));
        }
      }
    } catch (e) {
      print('Error building return product rows: $e');
      // Add a fallback row if there's an error
      rows.add(_buildOrderRow('Error loading products', 'N/A'));
    }

    // If no products found, show a message
    if (rows.isEmpty) {
      rows.add(_buildOrderRow('No products to return', 'N/A'));
    }

    return rows;
  }

  String _getReturnDate(ActivityModel task) {
    try {
      if (task.returnDate != null) {
        return task.returnDate!.toString().split(' ')[0];
      }
    } catch (e) {
      print('Error getting return date: $e');
    }
    return 'Not specified';
  }

  Widget _buildOrderDetailsLayout(ActivityModel task) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric( horizontal: 15),
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(color: Colors.grey, width: 0.2),
              ),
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
                        color:black5454,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      'Quantity',
                      style: GoogleFonts.poppins(
                        color:black5454,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                // Display real product data
                ..._buildProductRows(task),
              ],
            ),
          ),
        ),
        Expanded(
          child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildDetailItem('Delivery Date', _getDeliveryDate(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Urgent Order', _getUrgentOrderStatus(task)),
                      ],
                    ),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildDetailItem('Payment Type', _getPaymentType(task)),
                          if ((_getPaymentType(task).trim().toUpperCase() == 'BANK TRANSFER' ||
                                  _getPaymentType(task).trim().toUpperCase() == 'PAYMENT LINK' ||
                                  task.paymentType.trim().toUpperCase() == 'BANK TRANSFER' ||
                                  task.paymentType.trim().toUpperCase() == 'PAYMENT LINK') &&
                              task.referenceCode.isNotEmpty) ...[
                            const SizedBox(height: 30),
                            _buildDetailItem('Reference Code', task.referenceCode),
                          ],
                          const SizedBox(height: 30),
                          _buildDetailItem('Added Agent', _getAgentName(task)),
                          if (task.com.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 30.0),
                              child: _buildDetailItem('Completed by ', _getSafeString(task.com)),
                            ),
                          if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
                            Padding(
                              padding: const EdgeInsets.only(top: 30.0),
                              child: _buildDetailItem('Completion Remark', task.customerCareCompletionRemark),
                            ),
                        ]
                    )
                  ]
              )
          ),
        )
      ],
    );
  }

  Widget _buildNewConnectionDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row 1: Region, Route, Location, Customer Type, Customer Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', _getSafeString(task.newRegion))),
            Expanded(child: _buildDetailItem('Route', _getSafeString(task.newRoute))),
            Expanded(child: _buildDetailItem('Location', _getSafeString(task.location))),
            Expanded(child: _buildDetailItem('Customer Type', _getSafeString(task.newCustomerCategory))),
            Expanded(child: _buildDetailItem('Customer Name', _getSafeString(task.newCustomerName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Mobile Number, WhatsApp Number, Service Day, Required Bottles, Building Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber))),
            Expanded(child: _buildDetailItem('WhatsApp Number', _getSafeString(task.customerMainPhoneNumber))),
            Expanded(child: _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay))),
            Expanded(child: _buildDetailItem('Required Bottles', task.requiredBottles.toString())),
            Expanded(child: _buildDetailItem('Building Name', _getSafeString(task.newBuildingName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Building Number, Floor Number, Room Number, Building Location, Street Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Building Number', _getSafeString(task.customerBuildingName))),
            Expanded(child: _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo))),
            Expanded(child: _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo))),
            Expanded(
              child: InkWell(
                onTap: () {
                  // Handle building location click - could open map or show more details
                  final loc = task.buildingLocation.isNotEmpty ? task.buildingLocation : task.location;
                  if (isGoogleMapsUrl(loc)) {
                    openGoogleMapsLocation(loc);
                  } else {
                    print('Building location clicked: $loc');
                  }
                },
                child: _buildDetailItem('Building Location', _getSafeString(task.buildingLocation.isNotEmpty ? task.buildingLocation : task.location), isClickable: true),
              ),
            ),
            Expanded(child: _buildDetailItem('Street Name', _getSafeString(task.streetName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 4: Email, Current Consumption, Current Amount, DND Status, Current Supplier
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', _getSafeString(task.customerMainPhoneNumber))), // Using phone as email placeholder
            Expanded(child: _buildDetailItem('Current Consumption', task.requiredBottles.toString())),
            Expanded(child: _buildDetailItem('Current Amount', '')), // Placeholder - not in model
            Expanded(child: _buildDetailItem('DND Status', 'On')), // Placeholder - not in model
            Expanded(child: _buildDetailItem('Current Supplier', '')), // Placeholder - not in model
          ],
        ),
        const SizedBox(height: 16),

        // Row 5: Remarks, Added Agent, View Image Button
        Row(
          children: [
            Expanded(child: _buildDetailItem('Remarks', _getSafeString(task.remarks))),
            Expanded(child: _buildDetailItem('Added Agent', _getAgentName(task))),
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
                      color: Color(0xffDBF3FF)
                  ),
                  width: 181,
                  height: 41,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.image,
                        color: Color(0xff2C3F9D),
                      ),
                      const SizedBox(width: 8),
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
            Expanded(
                child:SizedBox()),
            Expanded(
                child:SizedBox()),

          ],
        ),
      ],
    );
  }

  Widget _buildNewCustomerDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row 1: Region, Route, Location, Customer Type, Customer Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', _getSafeString(task.customerRegion))),
            Expanded(child: _buildDetailItem('Route', _getSafeString(task.customerRoute))),
            Expanded(child: _buildDetailItem('Location', _getSafeString(task.location))),
            Expanded(child: _buildDetailItem('Customer Type', _getSafeString(task.customerCategory))),
            Expanded(child: _buildDetailItem('Customer Name', _getSafeString(task.customerName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 2: Mobile Number, WhatsApp Number, Service Day, Required Bottles, Building Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber))),
            Expanded(child: _buildDetailItem('WhatsApp Number', _getSafeString(task.customerMainPhoneNumber))),
            Expanded(child: _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay))),
            Expanded(child: _buildDetailItem('Required Bottles', task.requiredBottles.toString())),
            Expanded(child: _buildDetailItem('Building Name', _getSafeString(task.customerBuildingName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 3: Building Number, Floor Number, Room Number, Building Location, Street Name
        Row(
          children: [
            Expanded(child: _buildDetailItem('Building Number', _getSafeString(task.customerBuildingName))),
            Expanded(child: _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo))),
            Expanded(child: _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo))),
            Expanded(
              child: InkWell(
                onTap: () {
                  // Handle building location click - could open map or show more details
                  final loc = task.buildingLocation.isNotEmpty ? task.buildingLocation : task.location;
                  if (isGoogleMapsUrl(loc)) {
                    openGoogleMapsLocation(loc);
                  } else {
                    print('Building location clicked: $loc');
                  }
                },
                child: _buildDetailItem('Building Location', _getSafeString(task.buildingLocation.isNotEmpty ? task.buildingLocation : task.location), isClickable: true),
              ),
            ),
            Expanded(child: _buildDetailItem('Street Name', _getSafeString(task.streetName))),
          ],
        ),
        const SizedBox(height: 16),

        // Row 4: Email, Current Consumption, Current Amount, DND Status, Current Supplier
        Row(
          children: [
            Expanded(child: _buildDetailItem('Email', _getSafeString(task.customerMainPhoneNumber))), // Using phone as email placeholder
            Expanded(child: _buildDetailItem('Current Consumption', task.requiredBottles.toString())),
            Expanded(child: _buildDetailItem('Current Amount', '')), // Placeholder - not in model
            Expanded(child: _buildDetailItem('DND Status', 'On')), // Placeholder - not in model
            Expanded(child: _buildDetailItem('Current Supplier', '')), // Placeholder - not in model
          ],
        ),
        const SizedBox(height: 16),

        // Row 5: Remarks, Added Agent, View Image Button
        Row(
          children: [
            Expanded(child: _buildDetailItem('Remarks', _getSafeString(task.remarks))),
            Expanded(child: _buildDetailItem('Added Agent', _getAgentName(task))),
            if (task.com.isNotEmpty)
              Expanded(child: _buildDetailItem('Completed by ', _getSafeString(task.com))),
            if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
              Expanded(child: _buildDetailItem('Completion Remark', task.customerCareCompletionRemark)),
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
                      color: Color(0xffDBF3FF)
                  ),
                  width: 181,
                  height: 41,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.image,
                        color: Color(0xff2C3F9D),
                      ),
                      const SizedBox(width: 8),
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

  Widget _buildOtherCallDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            // Added Agent and View Image Button
            Row(
              children: [
                Expanded(
                  child: _buildDetailItem('Added Agent', _getAgentName(task)),
                ),
                if (task.com.isNotEmpty)
                  Expanded(
                    child: _buildDetailItem('Completed by ', _getSafeString(task.com)),
                  ),
                if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
                  Expanded(
                    child: _buildDetailItem('Completion Remark', task.customerCareCompletionRemark),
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
                          color: Color(0xffDBF3FF)
                      ),
                      width: 181,
                      height: 41,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.image,
                            color: Color(0xff2C3F9D),
                          ),
                          const SizedBox(width: 8),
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
        // Call Back Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Call Back Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            // Added Agent and Assigned To
            Row(
              children: [
                Expanded(
                  child: _buildDetailItem('Added Agent', _getAgentName(task)),
                ),
                if (task.com.isNotEmpty)
                  Expanded(
                    child: _buildDetailItem('Completed by ', _getSafeString(task.com)),
                  ),
                if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
                  Expanded(
                    child: _buildDetailItem('Completion Remark', task.customerCareCompletionRemark),
                  ),
                Expanded(
                  child: _buildDetailItem('Assigned to', _getSafeString(task.assignedTo)),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Customer Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Customer Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            // Column-based layout to match the image
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Column 1: Region, Customer ID, Floor Number
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Region', _getSafeString(task.customerRegion)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Customer ID', _getSafeString(task.customerId)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo)),
                    ],
                  ),
                ),

                // Column 2: Route, Mobile Number, Room Number
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Route', _getSafeString(task.customerRoute)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo)),
                    ],
                  ),
                ),

                // Column 3: Location, Service Day
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Location', _getSafeString(task.location)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay)),
                    ],
                  ),
                ),

                // Column 4: Customer Type, DSR Bottles
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Customer Type', _getSafeString(task.customerCategory)),
                      const SizedBox(height: 16),
                      _buildDetailItem('DSR Bottles', task.customerDsrBottles.toString()),
                    ],
                  ),
                ),

                // Column 5: Customer Name, Building Name
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Customer Name', _getSafeString(task.customerName)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Building Name', _getSafeString(task.customerBuildingName)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCancelledOrderDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Cancelled Order Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cancelled Order Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            // Three-column layout: Products, Delivery Info, Payment Info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Column: Products and Quantity
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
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
                        const SizedBox(height: 8),
                        Text(
                          'Quantity',
                          style: GoogleFonts.poppins(
                            color: black5454,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Display real product data
                        ..._buildProductRows(task),
                      ],
                    ),
                  ),
                ),

                // Middle Column: Delivery Information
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
                      children: [
                        _buildDetailItem('Delivery Date', _getDeliveryDate(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Urgent Order', _getUrgentOrderStatus(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Added Agent', _getAgentName(task)),
                        if (task.com.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 30.0),
                            child: _buildDetailItem('Completed by ', _getSafeString(task.com)),
                          ),
                        if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
                          Padding(
                            padding: const EdgeInsets.only(top: 30.0),
                            child: _buildDetailItem('Completion Remark', task.customerCareCompletionRemark),
                          ),
                      ],
                    ),
                  ),
                ),

                // Right Column: Payment and Assignment
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDetailItem('Payment Type', _getPaymentType(task)),
                        if ((_getPaymentType(task).trim().toUpperCase() == 'BANK TRANSFER' ||
                                  _getPaymentType(task).trim().toUpperCase() == 'PAYMENT LINK' ||
                                task.paymentType.trim().toUpperCase() == 'BANK TRANSFER' ||
                                  task.paymentType.trim().toUpperCase() == 'PAYMENT LINK') &&
                            task.referenceCode.isNotEmpty) ...[
                          const SizedBox(height: 30),
                          _buildDetailItem('Reference Code', task.referenceCode),
                        ],
                        const SizedBox(height: 30),
                        _buildDetailItem('Assigned to', _getSafeString(task.assignedTo)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Cancel Reason Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cancel Reason',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              task.cancellationReason.isNotEmpty
                  ? task.cancellationReason
                  : 'No cancellation reason provided',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Customer Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Customer Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            // Row 1: Region, Route, Location, Customer Type, Customer Name
            Row(
              children: [
                Expanded(child: _buildDetailItem('Region', _getSafeString(task.customerRegion))),
                Expanded(child: _buildDetailItem('Route', _getSafeString(task.customerRoute))),
                Expanded(child: _buildDetailItem('Location', _getSafeString(task.location))),
                Expanded(child: _buildDetailItem('Customer Type', _getSafeString(task.customerCategory))),
                Expanded(child: _buildDetailItem('Customer Name', _getSafeString(task.customerName))),
              ],
            ),
            const SizedBox(height: 16),

            // Row 2: Customer ID, Mobile Number, Service Day, DSR Bottles, Building Name
            Row(
              children: [
                Expanded(child: _buildDetailItem('Customer ID', _getSafeString(task.customerId))),
                Expanded(child: _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber))),
                Expanded(child: _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay))),
                Expanded(child: _buildDetailItem('DSR Bottles', task.customerDsrBottles.toString())),
                Expanded(child: _buildDetailItem('Building Name', _getSafeString(task.customerBuildingName))),
              ],
            ),
            const SizedBox(height: 16),

            // Row 3: Floor Number, Room Number
            Row(
              children: [
                Expanded(child: _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo))),
                Expanded(child: _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo))),
                const Expanded(child: SizedBox()), // Empty space
                const Expanded(child: SizedBox()), // Empty space
                const Expanded(child: SizedBox()), // Empty space
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRescheduledOrderDetailsLayout(ActivityModel task, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Rescheduled Order Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rescheduled Order Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            // Three-column layout: Products, Delivery Info, Payment Info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Column: Products and Quantity
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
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
                        const SizedBox(height: 8),
                        Text(
                          'Quantity',
                          style: GoogleFonts.poppins(
                            color: black5454,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Display real product data
                        ..._buildProductRows(task),
                      ],
                    ),
                  ),
                ),

                // Middle Column: Delivery Information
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
                      children: [
                        _buildDetailItem('Delivery Date', _getDeliveryDate(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Urgent Order', _getUrgentOrderStatus(task)),
                        const SizedBox(height: 30),
                        _buildDetailItem('Added Agent', _getAgentName(task)),
                        if (task.com.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 30.0),
                            child: _buildDetailItem('Completed by ', _getSafeString(task.com)),
                          ),
                        if (task.customerCareCompletionRemark.isNotEmpty && task.customerCareCompletionRemark != "-")
                          Padding(
                            padding: const EdgeInsets.only(top: 30.0),
                            child: _buildDetailItem('Completion Remark', task.customerCareCompletionRemark),
                          ),
                      ],
                    ),
                  ),
                ),

                // Right Column: Payment and Assignment
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildDetailItem('Payment Type', _getPaymentType(task)),
                        if ((_getPaymentType(task).trim().toUpperCase() == 'BANK TRANSFER' ||
                                  _getPaymentType(task).trim().toUpperCase() == 'PAYMENT LINK' ||
                                task.paymentType.trim().toUpperCase() == 'BANK TRANSFER' ||
                                  task.paymentType.trim().toUpperCase() == 'PAYMENT LINK') &&
                            task.referenceCode.isNotEmpty) ...[
                          const SizedBox(height: 30),
                          _buildDetailItem('Reference Code', task.referenceCode),
                        ],
                        const SizedBox(height: 30),
                        _buildDetailItem('Assigned to', _getSafeString(task.assignedTo)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Reschedule Reason Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reschedule Reason',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              task.phoneOrderRescheduledDate.isNotEmpty
                  ? 'Order rescheduled to ${task.phoneOrderRescheduledDate}'
                  : 'No reschedule reason provided',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Customer Details Section
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Customer Details',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            // Column-based layout to match the image
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Column 1: Region, Customer ID, Floor Number
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Region', _getSafeString(task.customerRegion)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Customer ID', _getSafeString(task.customerId)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo)),
                    ],
                  ),
                ),

                // Column 2: Route, Mobile Number, Room Number
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Route', _getSafeString(task.customerRoute)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo)),
                    ],
                  ),
                ),

                // Column 3: Location, Service Day
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Location', _getSafeString(task.location)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay)),
                    ],
                  ),
                ),

                // Column 4: Customer Type, DSR Bottles
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Customer Type', _getSafeString(task.customerCategory)),
                      const SizedBox(height: 16),
                      _buildDetailItem('DSR Bottles', task.customerDsrBottles.toString()),
                    ],
                  ),
                ),

                // Column 5: Customer Name, Building Name
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailItem('Customer Name', _getSafeString(task.customerName)),
                      const SizedBox(height: 16),
                      _buildDetailItem('Building Name', _getSafeString(task.customerBuildingName)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOrderRow(String product, String quantity,) {
    return Container(
      padding: const EdgeInsets.only(top: 12, bottom : 12, right: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            product,
            style: GoogleFonts.poppins(
              color:black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
          Text(
            quantity,
            style: GoogleFonts.poppins(
              color:black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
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
        return 'New Customer Details';
      case 'EXISTING CUSTOMER':
      case 'EXISTING_CUSTOMER':
        return 'Existing Customer Details';
      case 'PRODUCT RETURN':
        return 'Product Return Details';
      case 'NEW_CONNECTION':
        return 'New Connection Details';
      case 'SHIFT_LOCATION':
        return 'Location Shift Details';
      case 'OTHERCALL':
        return 'Other Call Details';
      default:
        return 'Order Details';
    }
  }

  List<Widget> _buildProductRows(ActivityModel task) {
    List<Widget> rows = [];

    // Handle different call types
    switch (task.callType.toUpperCase()) {
      case 'PHONEORDER':
      // Display products from productModel
        if (task.productModel.isNotEmpty) {
          for (var product in task.productModel) {
            rows.add(_buildOrderRow(
              product.productName,
              product.quantity.toString(),
            ));
          }
        } else {
          // Fallback to individual product fields if productModel is empty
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
            rows.add(_buildOrderRow('Hot/Cool Dispenser', task.hotcoolDispenser));
          }
        }
        break;

      case 'PRODUCT RETURN':
      // Display return product data
        if (task.productReturnData != null) {
          final fiveGallonData = task.productReturnData!['fiveGallonBottle'];
          if (fiveGallonData != null && fiveGallonData['quantity'] > 0) {
            rows.add(_buildOrderRow('Five Gallon Bottle', fiveGallonData['quantity'].toString()));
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

      case 'EXISTING CUSTOMER':
      case 'EXISTING_CUSTOMER':
      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
      // Display required bottles
        if (task.requiredBottles > 0) {
          rows.add(_buildOrderRow('Required Bottles', task.requiredBottles.toString()));
        }
        if (task.dsrBottles.isNotEmpty && task.dsrBottles != '0') {
          rows.add(_buildOrderRow('DSR Bottles', task.dsrBottles));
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

  String _getDeliveryDate(ActivityModel task) {
    switch (task.callType.toUpperCase()) {
      case 'PHONEORDER':
        return task.phoneOrderDeliveryDate.isNotEmpty
            ? task.phoneOrderDeliveryDate
            : 'Not specified';
      case 'EXISTING CUSTOMER':
      case 'EXISTING_CUSTOMER':
      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
        return task.deliveryDate.isNotEmpty
            ? task.deliveryDate
            : 'Not specified';
      case 'SHIFT_LOCATION':
        return task.shiftedDate.isNotEmpty
            ? task.shiftedDate
            : 'Not specified';
      default:
        return 'N/A';
    }
  }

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
      case 'EXISTING CUSTOMER':
      case 'EXISTING_CUSTOMER':
      case 'NEW CUSTOMER':
      case 'NEW_CONNECTION':
        return task.paymentType.isNotEmpty
            ? task.paymentType
            : 'Not specified';
      default:
        return 'N/A';
    }
  }

  String _getAgentName(ActivityModel task) {
    return task.agentName.isNotEmpty
        ? task.agentName
        : 'Unassigned';
  }

  Widget _buildCustomerDetailsCard(ActivityModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: GoogleFonts.poppins(
            color:black1111,
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 16),

        // First Row - Basic Customer Info
        Row(
          children: [
            Expanded(child: _buildDetailItem('Region', _getSafeString(task.customerRegion))),
            Expanded(child: _buildDetailItem('Route', _getSafeString(task.customerRoute))),
            Expanded(child: _buildDetailItem('Location', _getSafeString(task.location))),
            Expanded(child: _buildDetailItem('Customer Type', _getSafeString(task.customerCategory))),
            Expanded(child: _buildDetailItem('Customer Name', _getSafeString(task.customerName))),
          ],
        ),
        const SizedBox(height: 16),

        // Second Row - Contact & Service Info
        Row(
          children: [
            Expanded(child: _buildDetailItem('Customer ID', _getSafeString(task.customerId))),
            Expanded(child: _buildDetailItem('Mobile Number', _getSafeString(task.customerMainPhoneNumber))),
            Expanded(child: _buildDetailItem('Service Day', _getSafeString(task.customerDeliveryDay))),
            Expanded(child: _buildDetailItem('DSR Bottles', _getSafeString(task.dsrBottles))),
            Expanded(child: _buildDetailItem('Building Name', _getSafeString(task.customerBuildingName))),
          ],
        ),
        const SizedBox(height: 16),

        // Third Row - Address Details
        Row(
          children: [
            Expanded(child: _buildDetailItem('Floor Number', _getSafeString(task.customerFloorNo))),
            Expanded(child: _buildDetailItem('Room Number', _getSafeString(task.customerRoomNo))),
            Expanded(child: _buildDetailItem('Street Name', _getSafeString(task.streetName))),
            Expanded(child: _buildDetailItem('Landmark', _getSafeString(task.landMark))),
            Expanded(child: _buildDetailItem('Status', _getSafeString(task.customerStatus))),
          ],
        ),

        // Additional rows based on call type
        ..._buildCallTypeSpecificDetails(task),
      ],
    );
  }

  // Helper method to safely get string values

  String _getSafeString(dynamic value) {
    if (value == null) return 'N/A';
    if (value is String) return value.isNotEmpty ? value : 'N/A';
    if (value is List) return value.isNotEmpty ? value.join(', ') : 'N/A';
    return value.toString();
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
      case 'EXISTING CUSTOMER':
      case 'EXISTING_CUSTOMER':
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
          Expanded(child: _buildDetailItem('Main Issue', _getSafeString(task.mainIssue))),
          Expanded(child: _buildDetailItem('Sub Issue', _getSafeString(task.subIssue))),
          Expanded(child: _buildDetailItem('Sub Detail Issue', _getSafeString(task.subDetailIssue))),
          Expanded(child: _buildDetailItem('Complaint Status', _getSafeString(task.complaintStatus))),
          Expanded(child: _buildDetailItem('Assigned To', _getSafeString(task.assignedTo))),
        ],
      ),
    ];
  }

  List<Widget> _buildLocationShiftDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('Shift Date', _getSafeString(task.shiftedDate))),
          Expanded(child: _buildDetailItem('New Region', _getSafeString(task.shiftedRegion))),
          Expanded(child: _buildDetailItem('New Route', _getSafeString(task.shiftedRoute))),
          Expanded(child: _buildDetailItem('New Building', _getSafeString(task.shiftedBuildingName))),
          Expanded(child: _buildDetailItem('Shift Status', _getSafeString(task.shiftedStatus))),
        ],
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('New Floor', _getSafeString(task.shiftedFloor))),
          Expanded(child: _buildDetailItem('New Room', _getSafeString(task.shiftedRoomNo))),
          Expanded(child: _buildDetailItem('New Street', _getSafeString(task.shiftedStreet))),
          Expanded(child: _buildDetailItem('New Landmark', _getSafeString(task.shiftedLandmark))),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  List<Widget> _buildServiceRequestDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('Issue', _getSafeString(task.issue))),
          Expanded(child: _buildDetailItem('Complaint Brief', _getSafeString(task.complaintBrief))),
          Expanded(child: _buildDetailItem('Assigned To', _getSafeString(task.assignedTo))),
          Expanded(child: _buildDetailItem('Status', _getSafeString(task.customerStatus))),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  List<Widget> _buildProductReturnDetails(ActivityModel task) {
    return [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('Return Status', _getSafeString(task.returnStatus))),
          Expanded(child: _buildDetailItem('Return Date', task.returnDate?.toString().split(' ')[0] ?? 'N/A')),
          Expanded(child: _buildDetailItem('Assigned Route', _getSafeString(task.assignedRoute))),
          Expanded(child: _buildDetailItem('Remarks', _getSafeString(task.remarks))),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];
  }

  List<Widget> _buildNewCustomerDetails(ActivityModel task) {
    final List<Widget> list = [
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('Required Bottles', task.requiredBottles.toString())),
          Expanded(child: _buildDetailItem('Customer DSR Bottles', task.customerDsrBottles.toString())),
          Expanded(child: _buildDetailItem('New Region', _getSafeString(task.newRegion))),
          Expanded(child: _buildDetailItem('New Route', _getSafeString(task.newRoute))),
          Expanded(child: _buildDetailItem('New Customer Type', _getSafeString(task.newCustomerCategory))),
        ],
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(child: _buildDetailItem('New Building Name', _getSafeString(task.newBuildingName))),
          Expanded(child: _buildDetailItem('New Customer Name', _getSafeString(task.newCustomerName))),
          Expanded(child: _buildDetailItem('Added By Region', _getSafeString(task.addedByRegion))),
          Expanded(child: _buildDetailItem('Added By Route', _getSafeString(task.addedByRoute))),
          const Expanded(child: SizedBox()),
        ],
      ),
    ];

    final List<Map<String, String>> products = [];
    if (task.orderedProductsList != null && task.orderedProductsList!.isNotEmpty) {
      task.orderedProductsList!.forEach((productId, productData) {
        if (productData is Map) {
          final name = productData['NAME']?.toString() ?? productData['productName']?.toString() ?? 'Unknown Product';
          final qty = productData['QUANTITY']?.toString() ?? productData['qty']?.toString() ?? '0';
          products.add({'name': name, 'qty': qty});
        }
      });
    } else if (task.productModel.isNotEmpty) {
      for (var product in task.productModel) {
        products.add({
          'name': product.productName,
          'qty': product.quantity.toString().replaceAll(RegExp(r'\.0$'), ''),
        });
      }
    }

    if (products.isNotEmpty) {
      list.addAll([
        const SizedBox(height: 16),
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
        ...List.generate((products.length / 2).ceil(), (index) {
          final firstProductIndex = index * 2;
          final secondProductIndex = firstProductIndex + 1;
          final hasSecond = secondProductIndex < products.length;

          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Row(
              children: [
                Expanded(
                  child: _buildDetailItem(
                    'Name',
                    products[firstProductIndex]['name'] ?? '',
                  ),
                ),
                Expanded(
                  child: _buildDetailItem(
                    'Qty.',
                    products[firstProductIndex]['qty'] ?? '0',
                  ),
                ),
                if (hasSecond) ...[
                  Expanded(
                    child: _buildDetailItem(
                      'Name',
                      products[secondProductIndex]['name'] ?? '',
                    ),
                  ),
                  Expanded(
                    child: _buildDetailItem(
                      'Qty.',
                      products[secondProductIndex]['qty'] ?? '0',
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
      ]);
    }

    return list;
  }

  Widget _buildDetailItem(String label, String value, {bool isClickable = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              color:black5454,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: isClickable ? const Color(0xff2C3F9D) : black1111,
              fontWeight: FontWeight.w500,
              fontSize: 14,
              decoration: isClickable ? TextDecoration.underline : TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }

  // Image viewer method
  void _showImageViewer(BuildContext context, Uint8List imageBytes, String ticketId) {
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
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
