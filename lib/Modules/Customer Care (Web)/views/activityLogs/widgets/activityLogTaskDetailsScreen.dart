import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/utils/extention.dart';

import '../../../../../Constants/myColors.dart';
import '../../../Controllers/CustomerCareWebMainProvider.dart';
import '../../../modalClass/activityModel.dart';
import 'activityLogTaskCard.dart';

/// Full-screen read-only view displaying complete details for any Activity Log task.
class ActivityLogTaskDetailsScreen extends StatefulWidget {
  final ActivityModel task;

  const ActivityLogTaskDetailsScreen({
    super.key,
    required this.task,
  });

  @override
  State<ActivityLogTaskDetailsScreen> createState() =>
      _ActivityLogTaskDetailsScreenState();
}

class _ActivityLogTaskDetailsScreenState
    extends State<ActivityLogTaskDetailsScreen> {
  bool _isLoadingSupplemental = false;
  bool _isLoadingImage = false;
  String? _resolvedCancelledDate;
  String? _resolvedCancelledBy;
  String? _resolvedDeliveredDate;
  String? _resolvedDeliveredBy;
  String? _resolvedExpectedDelivery;

  @override
  void initState() {
    super.initState();
    _loadSupplementalDetails();
  }

  Future<void> _loadSupplementalDetails() async {
    final task = widget.task;
    final normalizedType = _normalizeCallType(task.callType);

    if (normalizedType == 'PHONEORDER') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final carePro =
            Provider.of<CustomerCareWebMainProvider>(context, listen: false);
        final targetPhoneOrderId =
            task.phoneOrderId.isNotEmpty && task.phoneOrderId != '-'
                ? task.phoneOrderId
                : task.id;
        if (targetPhoneOrderId.isNotEmpty &&
            targetPhoneOrderId != '-' &&
            carePro.lastFetchedBillPhoneOrderId != targetPhoneOrderId &&
            !carePro.isBillsLoading) {
          carePro.fetchBillsByPhoneOrderId(targetPhoneOrderId);
        }
      });
    }

    final statusUpper =
        ActivityLogTaskCard.getStatusText(task).trim().toUpperCase();
    final needsPhoneOrderDeliveryLookup = normalizedType == 'PHONEORDER' &&
        (_isMissing(task.deliveredDate) ||
            _isMissing(task.expectedDelivery) ||
            _isMissing(task.completedBy));
    final isQualityTicket = normalizedType == 'TICKET' &&
        (task.mainIssue.trim().toLowerCase().contains('quality') ||
            task.issue.trim().toLowerCase().contains('quality'));
    final needsTicketCompletionLookup = normalizedType == 'TICKET' &&
        ((!_isCancelledTask(task) &&
                (statusUpper == 'COMPLETED' ||
                    statusUpper == 'RESOLVED' ||
                    statusUpper == 'DELIVERED' ||
                    task.complaintStatus.trim().toUpperCase() == 'COMPLETED' ||
                    task.complaintStatus.trim().toUpperCase() == 'RESOLVED') &&
                (_isMissing(task.completedBy) ||
                    _isMissing(task.completedDate))) ||
            (isQualityTicket &&
                task.replacementBottleCount <= 0 &&
                task.requiredBottles <= 0));
    final needsCancelledLookup = _isCancelledTask(task) &&
        (_isMissing(task.cancelledDate) || _isMissing(task.cancelledByName));

    if (!needsPhoneOrderDeliveryLookup &&
        !needsTicketCompletionLookup &&
        !needsCancelledLookup) {
      return;
    }

    if (mounted) {
      setState(() => _isLoadingSupplemental = true);
    }

    try {
      if (needsPhoneOrderDeliveryLookup) {
        await _resolvePhoneOrderDeliveryFields(task);
      }
      if (needsTicketCompletionLookup) {
        await _resolveTicketCompletionFields(task);
      }
      if (needsCancelledLookup) {
        await _resolveCancelledDate(task);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingSupplemental = false;
          if (!_isMissing(task.cancelledDate)) {
            _resolvedCancelledDate = _formatDateTime(task.cancelledDate);
          }
          if (!_isMissing(task.cancelledByName)) {
            _resolvedCancelledBy = task.cancelledByName.trim();
          }
          if (!_isMissing(task.deliveredDate)) {
            _resolvedDeliveredDate = _formatDateTime(task.deliveredDate);
          }
          if (!_isMissing(task.completedBy)) {
            _resolvedDeliveredBy = task.completedBy.trim();
          }
          if (!_isMissing(task.expectedDelivery)) {
            _resolvedExpectedDelivery = task.expectedDelivery.trim();
          }
        });
      }
    }
  }

  Future<void> _resolveTicketCompletionFields(ActivityModel activity) async {
    void extractFields(Map<String, dynamic>? data) {
      if (data == null) return;
      if (_isMissing(activity.completedDate)) {
        final comp = data['COMPLETED_DATE'] ??
            data['COMPLETED_DATE_MILLIS'] ??
            data['COMPLETED_BY_DATE'] ??
            data['TASK_COMPLETED_BY_DATE'] ??
            data['completedDate'];
        if (!_isMissing(comp)) {
          activity.completedDate = comp;
        }
      }
      if (_isMissing(activity.completedBy)) {
        final compBy = data['COMPLETED_BY_NAME'] ??
            data['COMPLETED_BY'] ??
            data['COMPLETED_STAFF_NAME'] ??
            data['COMPLETED_STAFF'];
        if (!_isMissing(compBy)) {
          activity.completedBy = compBy.toString().trim();
        }
      }
      if (activity.replacementBottleCount <= 0) {
        final bottleCnt = int.tryParse(
                (data['REPLACEMENT_BOTTLE_COUNT'] ??
                        data['BOTTLE_COUNT'] ??
                        '0')
                    .toString()) ??
            0;
        if (bottleCnt > 0) {
          activity.replacementBottleCount = bottleCnt;
        }
      }
    }

    final id = activity.id.trim();
    final tId = activity.ticketId.trim();
    final docLookups =
        <Future<DocumentSnapshot<Map<String, dynamic>>> Function()>[
      if (id.isNotEmpty && id != '-')
        () => FirebaseFirestore.instance
            .collection('CUSTOMER_CARE_LOGS')
            .doc(id)
            .get(),
      if (id.isNotEmpty && id != '-')
        () => FirebaseFirestore.instance
            .collection('CUSTOMER_LOGS')
            .doc(id)
            .get(),
      if (tId.isNotEmpty && tId != '-')
        () => FirebaseFirestore.instance.collection('TICKETS').doc(tId).get(),
      if (id.isNotEmpty && id != '-')
        () => FirebaseFirestore.instance.collection('TICKETS').doc(id).get(),
    ];

    for (final lookup in docLookups) {
      try {
        final doc = await lookup();
        if (doc.exists) {
          extractFields(doc.data());
          if (!_isMissing(activity.completedDate) &&
              !_isMissing(activity.completedBy)) {
            return;
          }
        }
      } catch (_) {}
    }
  }

  Future<void> _resolvePhoneOrderDeliveryFields(ActivityModel activity) async {
    void extractFields(Map<String, dynamic>? data) {
      if (data == null) return;
      if (_isMissing(activity.deliveredDate)) {
        final del = data['DELIVERED_DATE'] ??
            data['DELIVERY_COMPLETED_DATE'] ??
            data['COMPLETED_DATE'] ??
            data['deliveredDate'];
        if (!_isMissing(del)) {
          activity.deliveredDate = del;
        }
      }
      if (_isMissing(activity.completedBy)) {
        final compBy = data['COMPLETED_BY_NAME'] ??
            data['COMPLETED_BY'] ??
            data['COMPLETED_STAFF_NAME'] ??
            data['COMPLETED_STAFF'] ??
            data['DELIVERED_BY_NAME'] ??
            data['DELIVERED_BY'];
        if (!_isMissing(compBy)) {
          activity.completedBy = compBy.toString().trim();
        }
      }
      if (_isMissing(activity.expectedDelivery)) {
        final exp = data['EXPECTED_DELIVERY'];
        if (!_isMissing(exp)) {
          activity.expectedDelivery = exp.toString().trim();
        }
      }
    }

    final id = activity.id.trim();
    final pId = activity.phoneOrderId.trim();
    final orderNum = activity.orderNumber.trim();

    if (id.isNotEmpty && id != '-') {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('CUSTOMER_CARE_LOGS')
            .doc(id)
            .get();
        if (doc.exists) extractFields(doc.data());
      } catch (_) {}
    }
    if (pId.isNotEmpty && pId != '-') {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('PHONE_ORDERS')
            .doc(pId)
            .get();
        if (doc.exists) extractFields(doc.data());
      } catch (_) {}
    }
    if (id.isNotEmpty && id != '-') {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('PHONE_ORDERS')
            .doc(id)
            .get();
        if (doc.exists) extractFields(doc.data());
      } catch (_) {}
    }
    if (orderNum.isNotEmpty && orderNum != '-') {
      try {
        final qs = await FirebaseFirestore.instance
            .collection('PHONE_ORDERS')
            .where('ORDER_NUMBER', isEqualTo: orderNum)
            .limit(1)
            .get();
        if (qs.docs.isNotEmpty) extractFields(qs.docs.first.data());
      } catch (_) {}
    }
  }

  Future<void> _resolveCancelledDate(ActivityModel activity) async {
    void extractFields(Map<String, dynamic>? data) {
      if (data == null) return;
      if (_isMissing(activity.cancelledDate)) {
        final val = data['CANCELLED_DATE'] ??
            data['CANCELLED_DATE_MILLIS'] ??
            data['VACATION_CANCELLED_DATE'] ??
            data['CANCEL_DATE'] ??
            data['CANCELLATION_DATE'] ??
            data['CANCELLED_AT'] ??
            data['STATUS_ACTION_DATE_TIME'] ??
            data['cancelledDate'] ??
            data['cancelled_date'];
        if (!_isMissing(val)) {
          activity.cancelledDate = val;
        }
      }
      if (_isMissing(activity.cancelledByName)) {
        final byVal = data['CANCELLED_BY_NAME'] ?? data['CANCELLED_BY'];
        if (!_isMissing(byVal)) {
          activity.cancelledByName = byVal.toString().trim();
        }
      }
    }

    final id = activity.id.trim();
    final pId = activity.phoneOrderId.trim();
    final tId = activity.ticketId.trim();
    final orderNum = activity.orderNumber.trim();

    final docLookups =
        <Future<DocumentSnapshot<Map<String, dynamic>>> Function()>[
      if (id.isNotEmpty && id != '-')
        () => FirebaseFirestore.instance
            .collection('CUSTOMER_CARE_LOGS')
            .doc(id)
            .get(),
      if (id.isNotEmpty && id != '-')
        () => FirebaseFirestore.instance
            .collection('CUSTOMER_LOGS')
            .doc(id)
            .get(),
      if (tId.isNotEmpty && tId != '-')
        () => FirebaseFirestore.instance.collection('TICKETS').doc(tId).get(),
      if (_normalizeCallType(activity.callType) == 'TICKET' &&
          id.isNotEmpty &&
          id != '-')
        () => FirebaseFirestore.instance.collection('TICKETS').doc(id).get(),
      if (pId.isNotEmpty && pId != '-')
        () => FirebaseFirestore.instance
            .collection('PHONE_ORDERS')
            .doc(pId)
            .get(),
      if (id.isNotEmpty && id != '-')
        () =>
            FirebaseFirestore.instance.collection('PHONE_ORDERS').doc(id).get(),
      if ((pId.isNotEmpty && pId != '-') || (id.isNotEmpty && id != '-'))
        () => FirebaseFirestore.instance
            .collection('CUSTOMER_CARE_PENDING_TASKS')
            .doc(pId.isNotEmpty && pId != '-' ? pId : id)
            .get(),
    ];

    for (final lookup in docLookups) {
      try {
        final doc = await lookup();
        if (doc.exists) {
          extractFields(doc.data());
          if (!_isMissing(activity.cancelledDate) &&
              !_isMissing(activity.cancelledByName)) {
            return;
          }
        }
      } catch (_) {}
    }

    if (orderNum.isNotEmpty && orderNum != '-') {
      try {
        final qs = await FirebaseFirestore.instance
            .collection('PHONE_ORDERS')
            .where('ORDER_NUMBER', isEqualTo: orderNum)
            .limit(1)
            .get();
        if (qs.docs.isNotEmpty) {
          extractFields(qs.docs.first.data());
        }
      } catch (_) {}
    }
  }

  Future<void> _openTaskImage(ActivityModel activity) async {
    final existing = activity.photo ?? activity.transactionImage;
    if (existing != null && existing.isNotEmpty) {
      _showImageViewer(imageBytes: existing, recordId: activity.id);
      return;
    }

    setState(() => _isLoadingImage = true);
    try {
      DocumentSnapshot<Map<String, dynamic>>? doc;
      final targetId = activity.id.trim();
      final ticketId = activity.ticketId.trim();

      if (_normalizeCallType(activity.callType) == 'TICKET') {
        if (ticketId.isNotEmpty && ticketId != '-') {
          final ticketDoc = await FirebaseFirestore.instance
              .collection('TICKETS')
              .doc(ticketId)
              .get();
          if (ticketDoc.exists) doc = ticketDoc;
        }
        if ((doc == null || !doc.exists) &&
            targetId.isNotEmpty &&
            targetId != '-') {
          final ticketDoc = await FirebaseFirestore.instance
              .collection('TICKETS')
              .doc(targetId)
              .get();
          if (ticketDoc.exists) doc = ticketDoc;
        }
      }
      if ((doc == null || !doc.exists) &&
          targetId.isNotEmpty &&
          targetId != '-') {
        final phoneDoc = await FirebaseFirestore.instance
            .collection('PHONE_ORDERS')
            .doc(targetId)
            .get();
        if (phoneDoc.exists) doc = phoneDoc;
      }
      if ((doc == null || !doc.exists) &&
          activity.orderNumber.isNotEmpty &&
          activity.orderNumber != '-') {
        final qs = await FirebaseFirestore.instance
            .collection('PHONE_ORDERS')
            .where('ORDER_NUMBER', isEqualTo: activity.orderNumber)
            .limit(1)
            .get();
        if (qs.docs.isNotEmpty) doc = qs.docs.first;
      }
      if ((doc == null || !doc.exists) &&
          targetId.isNotEmpty &&
          targetId != '-') {
        final logDoc = await FirebaseFirestore.instance
            .collection('CUSTOMER_CARE_LOGS')
            .doc(targetId)
            .get();
        if (logDoc.exists) doc = logDoc;
      }
      if ((doc == null || !doc.exists) &&
          targetId.isNotEmpty &&
          targetId != '-') {
        final custLogDoc = await FirebaseFirestore.instance
            .collection('CUSTOMER_LOGS')
            .doc(targetId)
            .get();
        if (custLogDoc.exists) doc = custLogDoc;
      }

      Uint8List? fetchedBytes;
      String? fetchedUrl;
      final data = doc?.data();
      if (data != null) {
        final rawImg = data['TRANSACTION_IMAGE'] ??
            data['DOCUMENT_IMAGE'] ??
            data['COMPLAINT_IMAGE'] ??
            data['image'] ??
            data['photo'];
        if (rawImg is String &&
            (rawImg.trim().startsWith('http://') ||
                rawImg.trim().startsWith('https://'))) {
          fetchedUrl = rawImg.trim();
        } else {
          fetchedBytes = _decodeImageBytes(rawImg);
        }
      }

      if (!mounted) return;
      if (fetchedBytes != null && fetchedBytes.isNotEmpty) {
        activity.photo = fetchedBytes;
        activity.transactionImage = fetchedBytes;
        _showImageViewer(imageBytes: fetchedBytes, recordId: activity.id);
      } else if (fetchedUrl != null && fetchedUrl.isNotEmpty) {
        _showImageViewer(imageUrl: fetchedUrl, recordId: activity.id);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No image available')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading image: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoadingImage = false);
      }
    }
  }

  Uint8List? _decodeImageBytes(dynamic rawImg) {
    if (rawImg == null) return null;
    Uint8List? bytes;
    if (rawImg is Blob) {
      bytes = rawImg.bytes;
    } else if (rawImg is Uint8List) {
      bytes = rawImg;
    } else if (rawImg is List) {
      bytes = Uint8List.fromList(List<int>.from(rawImg));
    } else if (rawImg is String && rawImg.trim().isNotEmpty) {
      try {
        var str = rawImg.trim();
        if (str.contains(',')) str = str.split(',').last;
        bytes = base64Decode(str);
      } catch (_) {}
    }
    if (bytes != null &&
        bytes.isNotEmpty &&
        bytes[0] != 0xFF &&
        bytes[0] != 0x89) {
      try {
        var decodedStr = utf8.decode(bytes).trim();
        if (decodedStr.contains(',')) decodedStr = decodedStr.split(',').last;
        bytes = base64Decode(decodedStr);
      } catch (_) {}
    }
    return bytes;
  }

  void _showImageViewer({
    Uint8List? imageBytes,
    String? imageUrl,
    required String recordId,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final dialogWidth = (screenWidth * 0.75).clamp(320.0, screenWidth * 0.9);
    final dialogHeight = (screenHeight * 0.8).clamp(320.0, screenHeight * 0.9);

    Widget imageErrorPlaceholder() => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 12),
              Text(
                'Failed to load image',
                style: GoogleFonts.poppins(
                  color: Colors.grey[300],
                  fontSize: 15,
                ),
              ),
            ],
          ),
        );

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Container(
          width: dialogWidth,
          height: dialogHeight,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              Center(
                child: InteractiveViewer(
                  panEnabled: true,
                  minScale: 0.5,
                  maxScale: 4.0,
                  child: (imageUrl != null && imageUrl.isNotEmpty)
                      ? Image.network(
                          imageUrl,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => imageErrorPlaceholder(),
                        )
                      : Image.memory(
                          imageBytes ?? Uint8List(0),
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => imageErrorPlaceholder(),
                        ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Material(
                  color: Colors.black.withValues(alpha: 0.7),
                  shape: const CircleBorder(),
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.of(dialogContext).pop(),
                  ),
                ),
              ),
              // if (recordId.isNotEmpty && recordId != '-')
              //   Positioned(
              //     bottom: 12,
              //     left: 12,
              //     child: Container(
              //       padding:
              //           const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              //       decoration: BoxDecoration(
              //         color: Colors.black.withValues(alpha: 0.7),
              //         borderRadius: BorderRadius.circular(16),
              //       ),
              //       child: Text(
              //         'Task ID: $recordId',
              //         style: GoogleFonts.poppins(
              //           color: Colors.white,
              //           fontSize: 13,
              //           fontWeight: FontWeight.w500,
              //         ),
              //       ),
              //     ),
              //   ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    final typeLabel = ActivityLogTaskCard.getActivityType(task.callType);
    final typeColor = ActivityLogTaskCard.getColorForCallType(task.callType);
    final typeIconPath = ActivityLogTaskCard.getIconForCallType(task.callType);
    final statusBadge = ActivityLogTaskCard.buildStatusBadge(task);

    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Column(
        children: [
          // Top Header Bar
          Container(
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => Navigator.of(context).pop(),
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.arrow_back_ios_new,
                          color: grey4F4F,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Back',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: grey4F4F,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: typeColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Image.asset(
                    typeIconPath,
                    color: typeColor,
                    errorBuilder: (_, __, ___) => Icon(
                        Icons.assignment_outlined,
                        color: typeColor,
                        size: 20),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$typeLabel Details',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: black1111,
                        ),
                      ),
                      Text(
                        task.orderNumber,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                if (_isLoadingSupplemental)
                  const Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                Tooltip(
                  message: !_isMissing(task.selectedChannel)
                      ? 'Channel: ${task.selectedChannel.trim()}'
                      : 'Channel',
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          ActivityLogTaskCard.getChannelIcon(
                              task.selectedChannel),
                          width: 16,
                          height: 16,
                          color: grey4F4F,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.call_outlined,
                            size: 16,
                            color: grey4F4F,
                          ),
                        ),
                        if (!_isMissing(task.selectedChannel)) ...[
                          const SizedBox(width: 6),
                          Text(
                            task.selectedChannel.trim(),
                            style: GoogleFonts.poppins(
                              color: grey4F4F,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                statusBadge,
              ],
            ),
          ),

          // Scrollable Details Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildOverviewCard(task),
                  const SizedBox(height: 16),
                  _buildTypeSpecificCard(task),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard(ActivityModel task) {
    final normalizedType = _normalizeCallType(task.callType);
    if (normalizedType == 'PHONEORDER') {
      return _buildPhoneOrderOverviewCard(task);
    }
    if (normalizedType == 'TICKET') {
      return _buildTicketOverviewCard(task);
    }
    if (normalizedType == 'SHIFT_LOCATION') {
      return _buildShiftLocationOverviewCard(task);
    }
    if (normalizedType == 'PRODUCT_RETURN') {
      return _buildReturnProductOverviewCard(task);
    }
    if (normalizedType == 'MARK_VACATION') {
      return _buildVacationOverviewCard(task);
    }
    if (normalizedType == 'SERVICE_REQUEST') {
      return _buildServiceRequestOverviewCard(task);
    }
    if (normalizedType == 'NEW_CONNECTION') {
      return _buildOverviewSectionLayout(
        task,
        items: _buildCommonOverviewItems(task),
      );
    }
    if (normalizedType == 'OTHERCALL') {
      return _buildOtherCallOverviewCard(task);
    }
    if (normalizedType == 'NEW_CUSTOMER' ||
        normalizedType == 'EXISTING_CUSTOMER') {
      return _buildOverviewSectionLayout(
        task,
        items: _buildCommonOverviewItems(task),
      );
    }

    final statusStr = ActivityLogTaskCard.getStatusText(task).trim();
    final statusUpper = statusStr.toUpperCase();
    final isPending = statusUpper == 'PENDING' || statusUpper.isEmpty;
    final rawActionTime = !isPending
        ? ActivityLogTaskCard.getActionTimeText(task, statusUpper)
        : '';
    final actionTime =
        !_isMissing(rawActionTime) ? _formatDateTime(rawActionTime) : '';

    final bookingDateTime =
        _formatDateTime(ActivityLogTaskCard.getBookingDateTime(task));
    final effectiveDate =
        _formatDateOnly(ActivityLogTaskCard.getEffectiveDateTime(task));
    final agentDisplay = !_isMissing(task.addedAdminType) &&
            task.addedAdminType.toLowerCase() != 'customer care'
        ? '${_safe(task.agentName)} (${task.addedAdminType})'
        : _safe(task.agentName);

    final rescheduledDateRaw = !_isMissing(task.phoneOrderRescheduledDate)
        ? task.phoneOrderRescheduledDate
        : task.rescheduledDate;

    return _buildOverviewSectionLayout(
      task,
      items: [
        _DetailField('Task Type',
            ActivityLogTaskCard.getActivityType(task.callType)),
        _DetailField(
            'Task Status', statusStr.isEmpty ? 'Pending' : statusStr),
        _DetailField('Channel', _safe(task.selectedChannel)),
        _DetailField('Booking Agent', agentDisplay),
        _DetailField('Booking Agent Type', _safe(task.addedAdminType)),
        _DetailField('Booking Date & Time', bookingDateTime),
        _DetailField('Effective Date', effectiveDate),
        _DetailField('Assigned To', _safe(task.assignedToDisplay)),
        if (task.assignedStaffName.isNotEmpty)
          _DetailField('Assigned Staff', task.assignedStaffName.join(', ')),
        if (task.assignedExecutiveStaffName.isNotEmpty)
          _DetailField(
            'Assigned Executive Staff',
            task.assignedExecutiveStaffName.join(', '),
          ),
        if (!_isMissing(task.assignedRoute))
          _DetailField('Assigned Route', task.assignedRoute),
        if (actionTime.isNotEmpty)
          _DetailField('Action Date & Time', actionTime),
        if (!_isMissing(task.completedBy))
          _DetailField('Completed / Delivered By', task.completedBy),
        if (!_isMissing(task.completedDate))
          _DetailField(
              'Completed Date & Time', _formatDateTime(task.completedDate))
        else if (!_isMissing(task.completedByDate))
          _DetailField('Completed Date & Time',
              _formatDateTime(task.completedByDate)),
        if (!_isMissing(task.acknowledgmentStatus))
          _DetailField('Acknowledgement Status', task.acknowledgmentStatus),
        if (!_isMissing(task.acknowledgedBy))
          _DetailField(
            task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
                ? 'Rejected By'
                : 'Accepted By',
            task.acknowledgedBy,
          ),
        if (!_isMissing(task.acknowledgedAt))
          _DetailField(
            'Acknowledgement Date & Time',
            _formatDateTime(task.acknowledgedAt),
          ),
        if (!_isMissing(rescheduledDateRaw))
          _DetailField(
              'Rescheduled Date', _formatDateOnly(rescheduledDateRaw)),
        if (!_isMissing(task.rescheduledByName))
          _DetailField('Rescheduled By', task.rescheduledByName),
        if (!_isMissing(task.rescheduledReason))
          _DetailField('Rescheduled Reason', task.rescheduledReason),
        if (_isCancelledTask(task)) ...[
          _DetailField('Cancelled By', _safe(task.cancelledByName)),
          _DetailField(
            'Cancelled Date & Time',
            _resolvedCancelledDate ??
                (_isMissing(task.cancelledDate)
                    ? '-'
                    : _formatDateTime(task.cancelledDate)),
          ),
          _DetailField(
            'Cancellation Reason',
            _safe(task.cancellationReason),
          ),
        ],
      ],
    );
  }

  Widget _buildPhoneOrderOverviewCard(ActivityModel task) {
    final statusStr = ActivityLogTaskCard.getStatusText(task).trim();
    final statusUpper = statusStr.toUpperCase();
    final isCancelled = _isCancelledTask(task);
    final isDelivered = !isCancelled &&
        (statusUpper == 'DELIVERED' ||
            statusUpper == 'COMPLETED' ||
            task.phoneOrderDeliveryStatus.trim().toUpperCase() == 'DELIVERED');
    final rawActionTime = isDelivered
        ? ActivityLogTaskCard.getActionTimeText(task, 'DELIVERED')
        : '';
    final actionTime =
        !_isMissing(rawActionTime) ? _formatDateTime(rawActionTime) : '';

    final bookingDateTime =
        _formatDateTime(ActivityLogTaskCard.getBookingDateTime(task));
    final effectiveDate =
        _formatDateOnly(ActivityLogTaskCard.getEffectiveDateTime(task));
    final agentDisplay = !_isMissing(task.addedAdminType) &&
            task.addedAdminType.toLowerCase() != 'customer care'
        ? '${_safe(task.agentName)} (${task.addedAdminType})'
        : _safe(task.agentName);

    final rescheduledDateRaw = !_isMissing(task.phoneOrderRescheduledDate)
        ? task.phoneOrderRescheduledDate
        : task.rescheduledDate;
    final expectedDeliveryText =
        _resolvedExpectedDelivery ?? _safe(task.expectedDelivery);
    final deliveredDateTimeText = !_isMissing(_resolvedDeliveredDate)
        ? _resolvedDeliveredDate!
        : (!_isMissing(task.deliveredDate)
            ? _formatDateTime(task.deliveredDate)
            : (!_isMissing(task.completedDate)
                ? _formatDateTime(task.completedDate)
                : (actionTime.isNotEmpty ? actionTime : '-')));
    final billAddedBy = context.select<CustomerCareWebMainProvider, String?>(
      (p) => p.phoneOrderedBill?.addedByName,
    );
    final deliveredByText = _firstValid([
      _resolvedDeliveredBy,
      task.completedBy,
      billAddedBy,
    ]);
    final cancelledByText = _firstValid([
      _resolvedCancelledBy,
      task.cancelledByName,
    ]);

    return _buildOverviewSectionLayout(
      task,
      items: [
        _DetailField('Booking Agent', agentDisplay),
        _DetailField('Booking Agent Type', _safe(task.addedAdminType)),
        _DetailField('Booking Date & Time', bookingDateTime),
        _DetailField('Effective Date', effectiveDate),
        _DetailField(
          'Assigned To Type',
          _firstValid([task.assignedTo, task.role]),
        ),
        _DetailField('Assigned To', _safe(task.assignedToDisplay)),
        _DetailField('Rescheduled Date', _formatDateOnly(rescheduledDateRaw)),
        _DetailField('Rescheduled By', _safe(task.rescheduledByName)),
        _DetailField('Rescheduled Reason', _safe(task.rescheduledReason)),
        _DetailField('Expected Delivery Time', expectedDeliveryText),
        _DetailField(
          'Acknowledgement Status',
          _safe(task.acknowledgmentStatus),
        ),
        _DetailField('Acknowledged By', _safe(task.acknowledgedBy)),
        _DetailField(
          'Acknowledgement Date & Time',
          _isMissing(task.acknowledgedAt)
              ? '-'
              : _formatDateTime(task.acknowledgedAt),
        ),
        if (isDelivered) ...[
          _DetailField('Delivered By', deliveredByText),
          _DetailField('Delivered Date & Time', deliveredDateTimeText),
        ],
        if (isCancelled) ...[
          _DetailField('Cancelled By', cancelledByText),
          _DetailField(
            'Cancelled Date & Time',
            _resolvedCancelledDate ??
                (_isMissing(task.cancelledDate)
                    ? '-'
                    : _formatDateTime(task.cancelledDate)),
          ),
          _DetailField(
            'Cancelled Reason',
            _safe(task.cancellationReason),
          ),
        ],
      ],
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          _buildImageActionRow(task, label: 'Transaction / Attached Image'),
        ],
      ),
    );
  }

  Widget _buildTicketOverviewCard(ActivityModel task) {
    final statusStr = ActivityLogTaskCard.getStatusText(task).trim();
    final statusUpper = statusStr.toUpperCase();
    final isCancelled = _isCancelledTask(task);
    final isCompleted = !isCancelled &&
        (statusUpper == 'COMPLETED' ||
            statusUpper == 'RESOLVED' ||
            statusUpper == 'DELIVERED' ||
            task.complaintStatus.trim().toUpperCase() == 'COMPLETED' ||
            task.complaintStatus.trim().toUpperCase() == 'RESOLVED');
    final rawActionTime = isCompleted
        ? ActivityLogTaskCard.getActionTimeText(
            task,
            statusUpper.isNotEmpty ? statusUpper : 'COMPLETED',
          )
        : '';
    final actionTime =
        !_isMissing(rawActionTime) ? _formatDateTime(rawActionTime) : '';

    final bookingDateTime =
        _formatDateTime(ActivityLogTaskCard.getBookingDateTime(task));
    final effectiveDate =
        _formatDateOnly(ActivityLogTaskCard.getEffectiveDateTime(task));
    final agentDisplay = !_isMissing(task.addedAdminType) &&
            task.addedAdminType.toLowerCase() != 'customer care'
        ? '${_safe(task.agentName)} (${task.addedAdminType})'
        : _safe(task.agentName);

    final rescheduledDateRaw = !_isMissing(task.phoneOrderRescheduledDate)
        ? task.phoneOrderRescheduledDate
        : task.rescheduledDate;
    final completedDateTimeText = !_isMissing(task.completedDate)
        ? _formatDateTime(task.completedDate)
        : (!_isMissing(task.completedByDate)
            ? _formatDateTime(task.completedByDate)
            : (actionTime.isNotEmpty ? actionTime : '-'));

    final isQualityIssue =
        task.mainIssue.trim().toLowerCase().contains('quality') ||
            task.issue.trim().toLowerCase().contains('quality');
    final bottleCountValue = task.replacementBottleCount > 0
        ? task.replacementBottleCount
        : task.requiredBottles;

    return _buildOverviewSectionLayout(
      task,
      extraHeaderBlock: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          _DetailBlock(
            label: 'Complaint Brief',
            value: _isMissing(task.complaintBrief)
                ? 'No complaint brief available'
                : task.complaintBrief,
          ),
        ],
      ),
      items: [
        _DetailField('Complaint Category', _safe(task.mainIssue)),
        _DetailField('Complaint', _safe(task.subIssue)),
        _DetailField('Sub issue', _safe(task.subDetailIssue)),
        _DetailField('Complaint Status', _safe(task.complaintStatus)),
        if (isQualityIssue)
          _DetailField(
            'Bottle Count',
            bottleCountValue > 0 ? bottleCountValue.toString() : '-',
          ),
        if (!isQualityIssue && task.requiredBottles > 0)
          _DetailField('Required Bottles', task.requiredBottles.toString()),
        if (!_isMissing(task.issue)) _DetailField('Issue', task.issue),
        _DetailField('Booking Agent', agentDisplay),
        _DetailField('Booking Agent Type', _safe(task.addedAdminType)),
        _DetailField('Booking Date & Time', bookingDateTime),
        _DetailField('Effective Date', effectiveDate),
        _DetailField(
          'Assigned To Type',
          _firstValid([task.assignedTo, task.role]),
        ),
        _DetailField('Assigned To', _safe(task.assignedToDisplay)),
        _DetailField('Rescheduled Date', _formatDateOnly(rescheduledDateRaw)),
        _DetailField('Rescheduled Reason', _safe(task.rescheduledReason)),
        _DetailField(
          'Acknowledgement Status',
          _safe(task.acknowledgmentStatus),
        ),
        _DetailField(
          'Acknowledgement Date & Time',
          _isMissing(task.acknowledgedAt)
              ? '-'
              : _formatDateTime(task.acknowledgedAt),
        ),
        if (isCompleted)
          _DetailField('Completed Date & Time', completedDateTimeText),
        if (isCancelled) ...[
          _DetailField(
            'Cancelled Date & Time',
            _resolvedCancelledDate ??
                (_isMissing(task.cancelledDate)
                    ? '-'
                    : _formatDateTime(task.cancelledDate)),
          ),
          _DetailField(
            'Cancelled Reason',
            _safe(task.cancellationReason),
          ),
        ],
      ],
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          _buildImageActionRow(task, label: 'Ticket / Attached Image'),
        ],
      ),
    );
  }

  List<_DetailField> _buildCommonOverviewItems(
    ActivityModel task, {
    bool includeEffectiveDate = true,
    bool includeAssignedTo = true,
    bool includeAssignedRoute = true,
    String? assignedToValue,
  }) {
    final bookingDateTime =
        _formatDateTime(ActivityLogTaskCard.getBookingDateTime(task));
    final effectiveDate =
        _formatDateOnly(ActivityLogTaskCard.getEffectiveDateTime(task));
    final agentDisplay = !_isMissing(task.addedAdminType) &&
            task.addedAdminType.toLowerCase() != 'customer care'
        ? '${_safe(task.agentName)} (${task.addedAdminType})'
        : _safe(task.agentName);
    final rescheduledDateRaw = !_isMissing(task.phoneOrderRescheduledDate)
        ? task.phoneOrderRescheduledDate
        : task.rescheduledDate;

    return [
      _DetailField('Booking Agent', agentDisplay),
      _DetailField('Booking Agent Type', _safe(task.addedAdminType)),
      _DetailField('Booking Date & Time', bookingDateTime),
      if (includeEffectiveDate) _DetailField('Effective Date', effectiveDate),
      if (includeAssignedTo)
        _DetailField(
          'Assigned To',
          assignedToValue ?? _safe(task.assignedToDisplay),
        ),
      if (task.assignedStaffName.isNotEmpty)
        _DetailField('Assigned Staff', task.assignedStaffName.join(', ')),
      if (task.assignedExecutiveStaffName.isNotEmpty)
        _DetailField(
          'Assigned Executive Staff',
          task.assignedExecutiveStaffName.join(', '),
        ),
      if (includeAssignedRoute && !_isMissing(task.assignedRoute))
        _DetailField('Assigned Route', task.assignedRoute),
      if (!_isMissing(task.completedBy))
        _DetailField('Completed / Delivered By', task.completedBy),
      if (!_isMissing(task.completedDate))
        _DetailField(
            'Completed Date & Time', _formatDateTime(task.completedDate))
      else if (!_isMissing(task.completedByDate))
        _DetailField(
            'Completed Date & Time', _formatDateTime(task.completedByDate)),
      if (!_isMissing(task.acknowledgmentStatus))
        _DetailField('Acknowledgement Status', task.acknowledgmentStatus),
      if (!_isMissing(task.acknowledgedBy))
        _DetailField(
          task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED'
              ? 'Rejected By'
              : 'Accepted By',
          task.acknowledgedBy,
        ),
      if (!_isMissing(task.acknowledgedAt))
        _DetailField(
          'Acknowledgement Date & Time',
          _formatDateTime(task.acknowledgedAt),
        ),
      if (!_isMissing(rescheduledDateRaw))
        _DetailField('Rescheduled Date', _formatDateOnly(rescheduledDateRaw)),
      if (!_isMissing(task.rescheduledByName))
        _DetailField('Rescheduled By', task.rescheduledByName),
      if (!_isMissing(task.rescheduledReason))
        _DetailField('Rescheduled Reason', task.rescheduledReason),
      if (_isCancelledTask(task)) ...[
        _DetailField('Cancelled By', _safe(task.cancelledByName)),
        _DetailField(
          'Cancelled Date & Time',
          _resolvedCancelledDate ??
              (_isMissing(task.cancelledDate)
                  ? '-'
                  : _formatDateTime(task.cancelledDate)),
        ),
        _DetailField(
          'Cancellation Reason',
          _safe(task.cancellationReason),
        ),
      ],
    ];
  }

  Widget _buildShiftLocationOverviewCard(ActivityModel task) {
    final deliveryDayText = _resolveShiftDeliveryDays(task);
    final shiftDateText = !_isMissing(task.shiftedDate)
        ? _formatDateOnly(task.shiftedDate)
        : (task.effectiveDate.year > 1970
            ? _formatDateOnly(task.effectiveDate)
            : '-');
    final buildingLocationText = !_isMissing(task.shiftingLocation) &&
            task.shiftingLocation != 'No Location selected'
        ? task.shiftingLocation
        : _safe(task.buildingLocation);

    return _buildOverviewSectionLayout(
      task,
      items: [
        ..._buildCommonOverviewItems(task),
        _DetailField('Shifted Region', _safe(task.shiftedRegion)),
        _DetailField('Shifted Route', _safe(task.shiftedRoute)),
        _DetailField('Building Location', buildingLocationText),
        _DetailField('Shifted Location', _safe(task.shiftedLocation)),
        _DetailField('Building Name', _safe(task.shiftedBuildingName)),
        _DetailField('Building Number', _safe(task.shiftedBuildingNumber)),
        _DetailField('Floor Number', _safe(task.shiftedFloor)),
        _DetailField('Room Number', _safe(task.shiftedRoomNo)),
        _DetailField('Street Name', _safe(task.shiftedStreet)),
        _DetailField('Landmark', _safe(task.shiftedLandmark)),
        _DetailField('Shifting Date', shiftDateText),
        _DetailField('Delivery Day', deliveryDayText),
        _DetailField(
          'Bottles Carried During Shift',
          _safe(task.dsrShift),
        ),
        _DetailField(
          'Bottles Needed in New Location',
          task.requiredBottles.toString(),
        ),
        _DetailField('Shifted Status', _safe(task.shiftedStatus)),
      ],
    );
  }

  Widget _buildReturnProductOverviewCard(ActivityModel task) {
    final returnedItems = _extractReturnProducts(task);

    return _buildOverviewSectionLayout(
      task,
      items: _buildCommonOverviewItems(task),
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 0.4),
          const SizedBox(height: 16),
          _buildProductsTable(
            'Returned Products',
            returnedItems,
            emptyText: 'No returned products',
          ),
          if (task.photo != null && task.photo!.isNotEmpty) ...[
            const SizedBox(height: 16),
            _buildImageActionRow(task,
                label: 'Return Image', checkRemoteIfNull: false),
          ],
        ],
      ),
    );
  }

  String _resolveServiceRequestAssignedTo(ActivityModel task) {
    final assignedCategory = _firstValid([task.assignedTo, task.role]);
    if (assignedCategory != '-' &&
        assignedCategory.trim().toLowerCase() != 'route') {
      return assignedCategory;
    }
    return _safe(task.assignedToDisplay);
  }

  Widget _buildServiceRequestOverviewCard(ActivityModel task) {
    final orderedProducts = _extractOrderedProducts(task);
    final hasPhoto = task.photo != null && task.photo!.isNotEmpty;

    return _buildOverviewSectionLayout(
      task,
      extraHeaderBlock: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          _DetailBlock(
            label: 'Complaint Brief',
            value: _isMissing(task.complaintBrief)
                ? 'No complaint brief available'
                : task.complaintBrief,
          ),
        ],
      ),
      items: [
        ..._buildCommonOverviewItems(
          task,
          assignedToValue: _resolveServiceRequestAssignedTo(task),
        ),
        _DetailField('Complaint Category', _safe(task.mainIssue)),
        if (!_isMissing(task.subIssue))
          _DetailField('Sub Issue', task.subIssue),
        if (!_isMissing(task.subDetailIssue))
          _DetailField('Detail Issue', task.subDetailIssue),
        if (!_isMissing(task.issue)) _DetailField('Issue', task.issue),
        if (!_isMissing(task.attentingBy))
          _DetailField('Attending By', task.attentingBy),
      ],
      footer: (orderedProducts.isNotEmpty || hasPhoto)
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (orderedProducts.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  _buildProductsTable('Products / Items', orderedProducts),
                ],
                if (hasPhoto) ...[
                  const SizedBox(height: 16),
                  _buildImageActionRow(task,
                      label: 'Service Request Image', checkRemoteIfNull: false),
                ],
              ],
            )
          : null,
    );
  }

  Widget _buildOtherCallOverviewCard(ActivityModel task) {
    final hasBrief = !_isMissing(task.complaintBrief);
    final hasPhoto = task.photo != null && task.photo!.isNotEmpty;

    return _buildOverviewSectionLayout(
      task,
      extraHeaderBlock: hasBrief
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                _DetailBlock(
                  label: 'Details / Brief',
                  value: task.complaintBrief,
                ),
              ],
            )
          : null,
      items: [
        ..._buildCommonOverviewItems(task),
        if (!_isMissing(task.attentingBy))
          _DetailField('Attending By', task.attentingBy),
        if (!_isMissing(task.issue)) _DetailField('Issue', task.issue),
      ],
      footer: hasPhoto
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                _buildImageActionRow(task,
                    label: 'Attached Image', checkRemoteIfNull: false),
              ],
            )
          : null,
    );
  }

  Widget _buildVacationOverviewCard(ActivityModel task) {
    return _buildOverviewSectionLayout(
      task,
      items: [
        ..._buildCommonOverviewItems(
          task,
          includeEffectiveDate: false,
          includeAssignedTo: false,
          includeAssignedRoute: false,
        ),
        _DetailField(
          'Vacation Start Date',
          _formatDateOnly(task.vacationFromDate),
        ),
        _DetailField(
          'Vacation End Date',
          _formatDateOnly(task.vacationToDate),
        ),
      ],
    );
  }

  Widget _buildOverviewSectionLayout(
    ActivityModel task, {
    required List<_DetailField> items,
    Widget? extraHeaderBlock,
    Widget? footer,
  }) {
    return _SectionCard(
      title: 'Task Overview',
      children: [
        _DetailBlock(
          label: 'Customer Message',
          value: _isMissing(task.customerMessage)
              ? 'No message provided'
              : task.customerMessage,
        ),
        if (extraHeaderBlock != null) extraHeaderBlock,
        if (!_isMissing(task.remarks) &&
            task.remarks.trim() != task.customerMessage.trim()) ...[
          const SizedBox(height: 12),
          _DetailBlock(label: 'Remarks', value: task.remarks),
        ],
        if (!_isMissing(task.customerCareCompletionRemark)) ...[
          const SizedBox(height: 12),
          _DetailBlock(
            label: 'Completion Remark',
            value: task.customerCareCompletionRemark,
          ),
        ],
        if (task.acknowledgmentStatus.trim().toUpperCase() == 'REJECTED' &&
            !_isMissing(task.rejectionRemark)) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xffFFF0F0),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xffFFD6D6)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rejection Remark',
                  style: GoogleFonts.poppins(
                    color: Colors.red[700],
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  task.rejectionRemark!,
                  style: GoogleFonts.poppins(
                    color: Colors.red[900],
                    fontWeight: FontWeight.w500,
                    fontSize: 13.5,
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        const Divider(height: 1, thickness: 0.4),
        const SizedBox(height: 16),
        _DetailGrid(items: items),
        if (footer != null) footer,
      ],
    );
  }

  Widget _buildTypeSpecificCard(ActivityModel task) {
    final type = _normalizeCallType(task.callType);
    switch (type) {
      case 'PHONEORDER':
        return _buildPhoneOrderProductsSection(task);
      case 'TICKET':
        return _buildTicketDetails(task);
      case 'SERVICE_REQUEST':
        return _buildServiceRequestDetails(task);
      case 'SHIFT_LOCATION':
        return _buildShiftLocationDetails(task);
      case 'PRODUCT_RETURN':
        return _buildReturnProductDetails(task);
      case 'MARK_VACATION':
        return _buildVacationDetails(task);
      case 'NEW_CONNECTION':
        return _buildNewConnectionDetails(task);
      case 'NEW_CUSTOMER':
      case 'EXISTING_CUSTOMER':
        return _buildCustomerInquiryDetails(task);
      case 'CALL_BACK':
        return _buildCallBackDetails(task);
      case 'OTHERCALL':
        return _buildOtherCallDetails(task);
      case 'CANCELLED_ORDER':
        return _buildCancelledOrderDetails(task);
      default:
        return _buildGenericTypeDetails(task);
    }
  }

  Widget _buildPhoneOrderProductsSection(ActivityModel task) {
    final orderedProducts = _extractOrderedProducts(task);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildProductsTable('Ordered Products', orderedProducts),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Consumer<CustomerCareWebMainProvider>(
                  builder: (context, carePro, _) {
                    if (carePro.isBillsLoading) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Delivered Products',
                            style: GoogleFonts.poppins(
                              color: black1111,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 18,
                                  height: 18,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                ),
                                SizedBox(width: 10),
                                Text('Loading delivered products...'),
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                    final bill = carePro.phoneOrderedBill;
                    final deliveredProducts = <Map<String, String>>[];
                    if (bill != null) {
                      if (bill.filledFiveGallonBottle != 0) {
                        deliveredProducts.add({
                          'name': 'Five Gallon Bottle',
                          'qty': bill.filledFiveGallonBottle.toString(),
                        });
                      }
                      for (final p in bill.products) {
                        deliveredProducts.add({
                          'name': p.name.isNotEmpty ? p.name : '-',
                          'qty': p.quantity.toString(),
                        });
                      }
                    }
                    return _buildProductsTable(
                      'Delivered Products',
                      deliveredProducts,
                      emptyText: 'No delivered products',
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketDetails(ActivityModel task) {
    final orderedProducts = _extractOrderedProducts(task);
    if (orderedProducts.isEmpty) {
      return const SizedBox.shrink();
    }
    return _SectionCard(
      title: 'Related Products',
      children: [
        _buildProductsTable('Related Products', orderedProducts),
      ],
    );
  }

  Widget _buildServiceRequestDetails(ActivityModel task) {
    return const SizedBox.shrink();
  }

  Widget _buildShiftLocationDetails(ActivityModel task) {
    final prevDeliveryDayText = task.customerDeliveryDay.isNotEmpty
        ? _formatDayList(task.customerDeliveryDay)
        : (task.deliveryDay.isNotEmpty
            ? _formatDayList(task.deliveryDay)
            : '-');
    final prevDsrText = !_isMissing(task.dsrBottles)
        ? task.dsrBottles.toString().trim()
        : (task.customerDsrBottles > 0
            ? task.customerDsrBottles.toString()
            : '-');

    return _SectionCard(
      title: 'Previous Customer Details',
      children: [
        _DetailGrid(
          items: [
            _DetailField('Region', _safe(task.customerRegion)),
            _DetailField('Route', _safe(task.customerRoute)),
            _DetailField('Location', _safe(task.location)),
            _DetailField('Building Location', _safe(task.buildingLocation)),
            _DetailField('Building Name', _safe(task.customerBuildingName)),
            _DetailField('Building Number', _safe(task.buildingNumber)),
            _DetailField('Floor Number', _safe(task.customerFloorNo)),
            _DetailField('Room Number', _safe(task.customerRoomNo)),
            _DetailField('Street Name', _safe(task.streetName)),
            _DetailField('Main Road', _safe(task.mainRoad)),
            _DetailField('Landmark', _safe(task.landMark)),
            _DetailField('Delivery Day', prevDeliveryDayText),
            _DetailField('DSR Bottles', prevDsrText),
          ],
        ),
      ],
    );
  }

  Widget _buildReturnProductDetails(ActivityModel task) {
    return const SizedBox.shrink();
  }

  Widget _buildVacationDetails(ActivityModel task) {
    return const SizedBox.shrink();
  }

  Widget _buildNewConnectionDetails(ActivityModel task) {
    final orderedProducts = _extractOrderedProducts(task);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionCard(
          title: 'New Connection Details',
          children: [
            _DetailGrid(
              items: [
                _DetailField(
                  'Region',
                  _firstValid([task.newRegion, task.customerRegion]),
                ),
                _DetailField(
                  'Route',
                  _firstValid([task.newRoute, task.customerRoute]),
                ),
                _DetailField(
                  'Customer Type',
                  _firstValid([
                    task.newCustomerCategory,
                    task.customerCategory,
                  ]),
                ),
                _DetailField(
                  'Customer Name',
                  _firstValid([
                    task.newCustomerName,
                    task.customerName,
                  ]),
                ),
                _DetailField(
                  'Customer ID',
                  _firstValid([task.customerCode, task.customerId]),
                ),
                _DetailField(
                  'Mobile Number',
                  _safe(task.customerMainPhoneNumber),
                ),
                _DetailField('WhatsApp Number', _safe(task.customerWhatsapp)),
                _DetailField('Email', _safe(task.email)),
                _DetailField(
                  'Service Day',
                  _formatDayList(task.deliveryDay),
                ),
                _DetailField(
                  'DSR Bottles',
                  task.customerDsrBottles > 0
                      ? task.customerDsrBottles.toString()
                      : _safe(task.dsrBottles),
                ),
                _DetailField(
                  'Required Bottles',
                  task.requiredBottles.toString(),
                ),
                _DetailField(
                  'Building Name',
                  _firstValid([
                    task.newBuildingName,
                    task.customerBuildingName,
                  ]),
                ),
                _DetailField(
                  'Building Number',
                  _safe(task.buildingNumber),
                ),
                _DetailField(
                  'Floor Number',
                  _safe(task.customerFloorNo),
                ),
                _DetailField(
                  'Room Number',
                  _safe(task.customerRoomNo),
                ),
                _DetailField(
                  'Building Location',
                  _firstValid([
                    task.buildingLocation,
                    task.location,
                  ]),
                ),
                _DetailField('Street Name', _safe(task.streetName)),
                _DetailField(
                    'Weekly Consumption', _safe(task.weeklyConsumption)),
                _DetailField(
                  'Current Amount',
                  task.customerPrice != 0 ? '${task.customerPrice} AED' : '-',
                ),
                _DetailField('DND Status', _safe(task.dndStatus)),
                _DetailField('Current Supplier', _safe(task.currentSupplier)),
                if (!_isMissing(task.fiveGallon))
                  _DetailField('Five Gallon', task.fiveGallon),
                if (!_isMissing(task.minidispenser))
                  _DetailField('Mini Dispenser', task.minidispenser),
                if (!_isMissing(task.bottleRack))
                  _DetailField('Bottle Rack', task.bottleRack),
                if (!_isMissing(task.hotcoolDispenser))
                  _DetailField('Hot & Cool Dispenser', task.hotcoolDispenser),
              ],
            ),
            if (orderedProducts.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Divider(height: 1, thickness: 0.4),
              const SizedBox(height: 16),
              _buildProductsTable('Ordered Products', orderedProducts),
            ],
            if (task.photo != null && task.photo!.isNotEmpty) ...[
              const SizedBox(height: 16),
              _buildImageActionRow(task,
                  label: 'Attached Image', checkRemoteIfNull: false),
            ],
          ],
        ),
        const SizedBox(height: 16),
        _SectionCard(
          title: 'Customer Details',
          children: [
            _DetailGrid(
              items: [
                _DetailField('Customer ID', _safe(task.addedCustomerID)),
                _DetailField('Customer Name', _safe(task.addedByCustomerName)),
                _DetailField('Customer Type', _safe(task.addedByCustomerType)),
                _DetailField(
                    'Mobile Number', _safe(task.addedCustomerMobileNumber)),
                _DetailField('Region', _safe(task.addedByRegion)),
                _DetailField('Route', _safe(task.addedByRoute)),
                _DetailField('Building Name', _safe(task.addedByBuildingName)),
                _DetailField(
                    'Building Number', _safe(task.addedByBuildingNumber)),
                _DetailField('Building Location',
                    _safe(task.addedCustomerBuildingLocation)),
                _DetailField(
                    'Floor Number', _safe(task.addedCustomerFloorNumber)),
                _DetailField(
                    'Room Number', _safe(task.addedCustomerRoomNumber)),
                _DetailField(
                  'Service Day',
                  task.addedCustomerDeliveryDay.isNotEmpty
                      ? _formatDayList(task.addedCustomerDeliveryDay)
                      : '-',
                ),
                _DetailField(
                  'DSR Bottles',
                  task.addedCustomerDsr > 0
                      ? task.addedCustomerDsr.toString()
                      : '-',
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomerInquiryDetails(ActivityModel task) {
    final orderedProducts = _extractOrderedProducts(task);
    return _SectionCard(
      title: ActivityLogTaskCard.getActivityType(task.callType),
      children: [
        _DetailGrid(
          items: [
            _DetailField(
              'Region',
              _firstValid([task.newRegion, task.customerRegion]),
            ),
            _DetailField(
              'Route',
              _firstValid([task.newRoute, task.customerRoute]),
            ),
            _DetailField(
              'Customer Name',
              _firstValid([task.newCustomerName, task.customerName]),
            ),
            _DetailField('Phone Number', _safe(task.customerMainPhoneNumber)),
            _DetailField('WhatsApp Number', _safe(task.customerWhatsapp)),
            _DetailField(
              'Customer Category',
              _firstValid([task.newCustomerCategory, task.customerCategory]),
            ),
            _DetailField('Location', _safe(task.location)),
            _DetailField(
              'Building Name',
              _firstValid([task.newBuildingName, task.customerBuildingName]),
            ),
            _DetailField('Building Number', _safe(task.buildingNumber)),
            _DetailField('Floor', _safe(task.customerFloorNo)),
            _DetailField('Room', _safe(task.customerRoomNo)),
            _DetailField(
                'Building Map Location', _safe(task.buildingLocation)),
            _DetailField(
              'Service Day',
              task.deliveryDay.isNotEmpty
                  ? _formatDayList(task.deliveryDay)
                  : '-',
            ),
            _DetailField('Email', _safe(task.email)),
            _DetailField('Street', _safe(task.streetName)),
            _DetailField('Landmark', _safe(task.landMark)),
            _DetailField('Required Bottles', task.requiredBottles.toString()),
            _DetailField('Customer Status', _safe(task.customerStatus)),
            _DetailField('Weekly Consumption', _safe(task.weeklyConsumption)),
            _DetailField(
              'Current Amount',
              task.customerPrice != 0 ? '${task.customerPrice} AED' : '-',
            ),
            _DetailField('DND Status', _safe(task.dndStatus)),
            _DetailField('Current Supplier', _safe(task.currentSupplier)),
            if (!_isMissing(task.paymentMode))
              _DetailField('Payment Mode', task.paymentMode),
            if (!_isMissing(task.paymentTerm))
              _DetailField('Payment Term', task.paymentTerm),
            if (!_isMissing(task.creditLimit))
              _DetailField('Credit Limit', task.creditLimit),
            if (!_isMissing(task.fiveGallon))
              _DetailField('Five Gallon', task.fiveGallon),
            if (!_isMissing(task.minidispenser))
              _DetailField('Mini Dispenser', task.minidispenser),
            if (!_isMissing(task.bottleRack))
              _DetailField('Bottle Rack', task.bottleRack),
            if (!_isMissing(task.hotcoolDispenser))
              _DetailField('Hot & Cool Dispenser', task.hotcoolDispenser),
          ],
        ),
        if (orderedProducts.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 0.4),
          const SizedBox(height: 16),
          _buildProductsTable('Order Details', orderedProducts),
        ],
        if (task.photo != null && task.photo!.isNotEmpty) ...[
          const SizedBox(height: 16),
          _buildImageActionRow(task,
              label: 'Attached Image', checkRemoteIfNull: false),
        ],
      ],
    );
  }

  Widget _buildCallBackDetails(ActivityModel task) {
    return _SectionCard(
      title: 'Call Back Details',
      children: [
        _DetailGrid(
          items: [
            _DetailField('Call Back Status', _safe(task.calledStatus)),
            _DetailField('Attending By', _safe(task.attentingBy)),
            _DetailField('Called By', _safe(task.calledBy)),
            _DetailField('Called Date', _formatDateOnly(task.calledDate)),
            _DetailField('Called Time', _safe(task.calledTime)),
          ],
        ),
        if (!_isMissing(task.complaintBrief) || !_isMissing(task.issue)) ...[
          const SizedBox(height: 12),
          _DetailBlock(
            label: 'Call Details',
            value: !_isMissing(task.complaintBrief)
                ? task.complaintBrief
                : task.issue,
          ),
        ],
      ],
    );
  }

  Widget _buildOtherCallDetails(ActivityModel task) {
    return const SizedBox.shrink();
  }

  Widget _buildCancelledOrderDetails(ActivityModel task) {
    final orderedProducts = _extractOrderedProducts(task);
    return _SectionCard(
      title: 'Cancelled Order Details',
      children: [
        _DetailGrid(
          items: [
            _DetailField('Order Number', _safe(task.orderNumber)),
            _DetailField(
              'Order Status',
              _safe(!_isMissing(task.cancelledOrderStatus)
                  ? task.cancelledOrderStatus
                  : 'Cancelled'),
            ),
            _DetailField('Cancelled By', _safe(task.cancelledByName)),
            _DetailField(
              'Cancelled Date & Time',
              _resolvedCancelledDate ??
                  (_isMissing(task.cancelledDate)
                      ? '-'
                      : _formatDateTime(task.cancelledDate)),
            ),
            _DetailField(
              'Cancellation Reason',
              _safe(task.cancellationReason),
            ),
            _DetailField('Urgent Order', task.urgentOrder ? 'Yes' : 'No'),
            _DetailField(
              'Scheduled Delivery Date',
              _formatDateOnly(
                !_isMissing(task.phoneOrderDeliveryDate)
                    ? task.phoneOrderDeliveryDate
                    : task.deliveryDate,
              ),
            ),
            _DetailField(
              'Scheduled Delivery Time',
              _safe(
                !_isMissing(task.phoneOrderDeliveryTime)
                    ? task.phoneOrderDeliveryTime
                    : task.deliveryTime,
              ),
            ),
            _DetailField('Payment Type', _safe(task.paymentType)),
          ],
        ),
        if (orderedProducts.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 0.4),
          const SizedBox(height: 16),
          _buildProductsTable('Ordered Products', orderedProducts),
        ],
      ],
    );
  }

  Widget _buildGenericTypeDetails(ActivityModel task) {
    final orderedProducts = _extractOrderedProducts(task);
    return _SectionCard(
      title: 'Task Details',
      children: [
        _DetailGrid(
          items: [
            _DetailField('Issue', _safe(task.issue)),
            _DetailField('Main Issue', _safe(task.mainIssue)),
            _DetailField('Sub Issue', _safe(task.subIssue)),
            _DetailField('Detail Issue', _safe(task.subDetailIssue)),
            _DetailField('Attending By', _safe(task.attentingBy)),
          ],
        ),
        if (!_isMissing(task.complaintBrief)) ...[
          const SizedBox(height: 12),
          _DetailBlock(label: 'Brief', value: task.complaintBrief),
        ],
        if (orderedProducts.isNotEmpty) ...[
          const SizedBox(height: 16),
          _buildProductsTable('Products', orderedProducts),
        ],
        if (task.photo != null && task.photo!.isNotEmpty) ...[
          const SizedBox(height: 16),
          _buildImageActionRow(task,
              label: 'Attached Image', checkRemoteIfNull: false),
        ],
      ],
    );
  }

  Widget _buildImageActionRow(
    ActivityModel task, {
    required String label,
    bool checkRemoteIfNull = true,
  }) {
    final hasCachedImage = (task.photo != null && task.photo!.isNotEmpty) ||
        (task.transactionImage != null && task.transactionImage!.isNotEmpty);

    return Row(
      children: [
        if (hasCachedImage || checkRemoteIfNull)
          InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: _isLoadingImage ? null : () => _openTaskImage(task),
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xffDBF3FF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isLoadingImage)
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  else
                    SvgPicture.asset(
                      'assets/web/icons/blueImageIcon.svg',
                      width: 18,
                    ),
                  const SizedBox(width: 8),
                  Text(
                    'View $label',
                    style: GoogleFonts.poppins(
                      color: const Color(0xff2C3F9D),
                      fontWeight: FontWeight.w500,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          _DetailBlock(label: label, value: 'No image'),
      ],
    );
  }

  Widget _buildProductsTable(
    String title,
    List<Map<String, String>> products, {
    String emptyText = 'No products',
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 10),
        if (products.isEmpty)
          Text(
            emptyText,
            style: GoogleFonts.poppins(
              color: Colors.grey[600],
              fontSize: 13,
            ),
          )
        else
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(8)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text(
                          'Product',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: black5454,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          'Quantity',
                          textAlign: TextAlign.end,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: black5454,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ...products.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final item = entry.value;
                  return Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      border: idx == 0
                          ? Border(top: BorderSide(color: Colors.grey.shade200))
                          : Border(
                              top: BorderSide(color: Colors.grey.shade200)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            item['name'] ?? '-',
                            style: GoogleFonts.poppins(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w500,
                              color: black1111,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            item['qty'] ?? '0',
                            textAlign: TextAlign.end,
                            style: GoogleFonts.poppins(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: black1111,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
      ],
    );
  }

  List<Map<String, String>> _extractOrderedProducts(ActivityModel task) {
    final List<Map<String, String>> items = [];
    if (task.orderedProductsList != null &&
        task.orderedProductsList!.isNotEmpty) {
      task.orderedProductsList!.forEach((_, productData) {
        if (productData is Map) {
          final name = productData['NAME']?.toString() ??
              productData['productName']?.toString() ??
              'Unknown Product';
          final qty = productData['QUANTITY']?.toString() ??
              productData['qty']?.toString() ??
              '0';
          items.add({'name': name, 'qty': qty});
        }
      });
    } else if (task.productModel.isNotEmpty) {
      for (final product in task.productModel) {
        items.add({
          'name': product.productName,
          'qty': product.quantity.toString().replaceAll(RegExp(r'\.0$'), ''),
        });
      }
    }
    return items;
  }

  List<Map<String, String>> _extractReturnProducts(ActivityModel task) {
    final List<Map<String, String>> items = [];
    final data = task.productReturnData;
    if (data != null) {
      final fiveGallonData = data['fiveGallonBottle'];
      if (fiveGallonData is Map) {
        final qty = fiveGallonData['return'] ?? fiveGallonData['quantity'];
        if (qty != null && (num.tryParse(qty.toString()) ?? 0) > 0) {
          items.add({'name': 'Five Gallon Bottle', 'qty': qty.toString()});
        }
      }
      final products = data['products'];
      if (products is Map) {
        products.forEach((productName, productData) {
          if (productData is Map) {
            final qty = productData['return'] ?? productData['quantity'];
            if (qty != null && (num.tryParse(qty.toString()) ?? 0) > 0) {
              items.add({
                'name': productName.toString(),
                'qty': qty.toString(),
              });
            }
          }
        });
      }
    }
    if (items.isEmpty) {
      return _extractOrderedProducts(task);
    }
    return items;
  }

  String _resolveShiftDeliveryDays(ActivityModel task) {
    if (task.shiftingDelivery != null && task.shiftingDelivery!.isNotEmpty) {
      return _formatDayList(task.shiftingDelivery!);
    }
    if (task.deliveryDays.isNotEmpty) {
      return _formatDayList(task.deliveryDays);
    }
    if (task.deliveryDay.isNotEmpty) {
      return _formatDayList(task.deliveryDay);
    }
    return '-';
  }

  String _normalizeCallType(String rawType) {
    switch (rawType.trim().toUpperCase()) {
      case 'PHONEORDER':
      case 'PHONE ORDER':
      case 'PHONE_ORDER':
      case 'PHONEORDERS':
      case 'PHONE_ORDERS':
      case 'PHONE ORDERS':
        return 'PHONEORDER';
      case 'TICKET':
      case 'TICKETS RAISED':
        return 'TICKET';
      case 'SERVICE_REQUEST':
      case 'SERVICE REQUEST':
        return 'SERVICE_REQUEST';
      case 'SHIFT_LOCATION':
      case 'SHIFT LOCATION':
      case 'LOCATION SHIFTED':
      case 'LOCATION_SHIFTED':
      case 'SHIFT - LOCATION':
        return 'SHIFT_LOCATION';
      case 'PRODUCT RETURN':
      case 'PRODUCT_RETURN':
      case 'RETURN PRODUCT':
      case 'RETURN_PRODUCT':
        return 'PRODUCT_RETURN';
      case 'MARK VACATION':
      case 'MARK_VACATION':
      case 'ON VACATION':
      case 'ON_VACATION':
      case 'VACATION':
        return 'MARK_VACATION';
      case 'NEW_CONNECTION':
      case 'NEW CONNECTION':
        return 'NEW_CONNECTION';
      case 'NEW CUSTOMER':
      case 'NEW_CUSTOMER':
        return 'NEW_CUSTOMER';
      case 'EXISTING CUSTOMER':
      case 'EXISTING_CUSTOMER':
        return 'EXISTING_CUSTOMER';
      case 'CALL_BACK':
      case 'CALL BACK':
        return 'CALL_BACK';
      case 'OTHERCALL':
      case 'OTHER':
      case 'OTHER CALL':
        return 'OTHERCALL';
      case 'CANCELLED_ORDER':
      case 'CANCELLED ORDER':
      case 'CANCEL ORDER':
        return 'CANCELLED_ORDER';
      default:
        return rawType.trim().toUpperCase();
    }
  }

  bool _isCancelledTask(ActivityModel task) {
    final statusUpper =
        ActivityLogTaskCard.getStatusText(task).trim().toUpperCase();
    return statusUpper == 'CANCELLED' ||
        statusUpper == 'CANCELED' ||
        task.phoneOrderDeliveryStatus.toUpperCase() == 'CANCELLED' ||
        task.cancelledOrderStatus.toUpperCase() == 'CANCELLED' ||
        task.customerStatus.toUpperCase() == 'CANCELLED' ||
        task.otherCallStatus.toUpperCase() == 'CANCELLED' ||
        task.callType.toUpperCase().contains('CANCEL') ||       
        !_isMissing(task.cancelledByName) ||
        !_isMissing(task.cancellationReason);
  }

  bool _isMissing(dynamic value) {
    if (value == null) return true;
    final s = value.toString().trim();
    return s.isEmpty ||
        s == '-' ||
        s.toLowerCase() == 'null' ||
        s.toLowerCase() == 'n/a' ||
        s == '---';
  }

  String _safe(dynamic value) {
    if (_isMissing(value)) return '-';
    return value.toString().trim();
  }

  String _firstValid(List<String?> candidates) {
    for (final item in candidates) {
      if (!_isMissing(item)) return item!.trim();
    }
    return '-';
  }

  String _formatDayList(List<dynamic> days) {
    final cleaned = days
        .where((e) => !_isMissing(e))
        .map((e) => e.toString().trim().toLowerCase())
        .toList();
    if (cleaned.isEmpty) return '-';
    return cleaned.join(', ').toShortDays();
  }

  DateTime? _parseDate(dynamic rawVal) {
    if (_isMissing(rawVal)) return null;
    if (rawVal is Timestamp) return rawVal.toDate();
    if (rawVal is DateTime) return rawVal;
    final str = rawVal.toString().trim();
    final ts = int.tryParse(str);
    if (ts != null && ts > 0) {
      final dt = ts.toString().length == 10
          ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
          : DateTime.fromMillisecondsSinceEpoch(ts);
      return dt.toUtc().add(const Duration(hours: 4));
    }
    DateTime? dt = DateTime.tryParse(str);
    if (dt != null) {
      return dt.year < 100
          ? DateTime(
              dt.year + 2000, dt.month, dt.day, dt.hour, dt.minute, dt.second)
          : dt;
    }
    const formats = [
      'dd MMMM yyyy, hh:mm a',
      'd MMMM yyyy, hh:mm a',
      'dd MMM yyyy, hh:mm a',
      'd MMM yyyy, hh:mm a',
      'yyyy-MM-dd HH:mm:ss',
      'dd-MM-yyyy HH:mm:ss',
      'dd-MM-yyyy hh:mm a',
      'dd/MM/yyyy hh:mm a',
      'dd-MM-yyyy',
      'dd/MM/yyyy',
      'yyyy/MM/dd',
      'dd MMM yyyy',
      'dd MMMM yyyy',
    ];
    for (final fmt in formats) {
      try {
        final parsed = DateFormat(fmt).parse(str);
        return parsed.year < 100
            ? DateTime(parsed.year + 2000, parsed.month, parsed.day,
                parsed.hour, parsed.minute, parsed.second)
            : parsed;
      } catch (_) {}
    }
    return null;
  }

  String _formatDateOnly(dynamic rawVal) {
    if (_isMissing(rawVal)) return '-';
    DateTime? dt = _parseDate(rawVal);
    if (dt == null) {
      final cardFormatted = ActivityLogTaskCard.formatFullDateTime(rawVal);
      if (cardFormatted.isNotEmpty) {
        dt = _parseDate(cardFormatted);
      }
    }
    if (dt != null) {
      return DateFormat('dd MMM yyyy').format(dt);
    }
    return rawVal.toString().trim();
  }

  String _formatDateTime(dynamic rawVal) {
    if (_isMissing(rawVal)) return '-';
    DateTime? dt = _parseDate(rawVal);
    String sourceStr = rawVal.toString().trim();
    if (dt == null) {
      final cardFormatted = ActivityLogTaskCard.formatFullDateTime(rawVal);
      if (cardFormatted.isNotEmpty) {
        sourceStr = cardFormatted;
        dt = _parseDate(cardFormatted);
      }
    }
    if (dt != null) {
      final isDateOnlyString = rawVal is String &&
          !sourceStr.contains(':') &&
          dt.hour == 0 &&
          dt.minute == 0 &&
          dt.second == 0;
      return isDateOnlyString
          ? DateFormat('dd MMM yyyy').format(dt)
          : DateFormat('dd MMM yyyy, hh:mm a').format(dt);
    }
    return sourceStr;
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SectionCard({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}

class _DetailField {
  final String label;
  final String value;

  const _DetailField(this.label, this.value);
}

class _DetailGrid extends StatelessWidget {
  final List<_DetailField> items;

  const _DetailGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 4
            : (constraints.maxWidth >= 560 ? 3 : 2);
        const spacing = 16.0;
        final itemWidth =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: 16,
          children: items.map((item) {
            return SizedBox(
              width: itemWidth,
              child: _DetailBlock(label: item.label, value: item.value),
            );
          }).toList(),
        );
      },
    );
  }
}

class _DetailBlock extends StatelessWidget {
  final String label;
  final String value;

  const _DetailBlock({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final display = value.trim().isEmpty ? '-' : value.toShortDays();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            color: black5454,
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          display,
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
