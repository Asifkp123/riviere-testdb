import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class OrderTraceEvent {
  final String title;
  final String subtitle;
  final DateTime? timestamp;
  final String formattedTime;
  final IconData icon;
  final Color iconColor;
  final Color badgeColor;
  final String? badgeText;
  final Map<String, String> details;
  final bool isAlert;
  final bool isSuccess;

  OrderTraceEvent({
    required this.title,
    required this.subtitle,
    this.timestamp,
    required this.formattedTime,
    required this.icon,
    required this.iconColor,
    required this.badgeColor,
    this.badgeText,
    this.details = const {},
    this.isAlert = false,
    this.isSuccess = false,
  });
}

class OrderTraceRoadmapDialog extends StatefulWidget {
  final String? initialOrderNumber;

  const OrderTraceRoadmapDialog({
    super.key,
    this.initialOrderNumber,
  });

  @override
  State<OrderTraceRoadmapDialog> createState() =>
      _OrderTraceRoadmapDialogState();
}

class _OrderTraceRoadmapDialogState extends State<OrderTraceRoadmapDialog> {
  final TextEditingController _orderNumberController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  bool _isLoading = false;
  String? _errorMessage;
  List<OrderTraceEvent> _events = [];
  List<Map<String, dynamic>> _matchedDocs = [];
  Map<String, dynamic>? _primaryOrderData;

  @override
  void initState() {
    super.initState();
    if (widget.initialOrderNumber != null &&
        widget.initialOrderNumber!.trim().isNotEmpty) {
      _orderNumberController.text = widget.initialOrderNumber!.trim();
      _traceOrder(widget.initialOrderNumber!.trim());
    }
  }

  @override
  void dispose() {
    _orderNumberController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  Future<void> _traceOrder(String orderNumInput) async {
    final queryText = orderNumInput.trim();
    if (queryText.isEmpty) {
      setState(() {
        _errorMessage = "Please enter an order number to trace.";
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _events = [];
      _matchedDocs = [];
      _primaryOrderData = null;
    });

    try {
      final List<Map<String, dynamic>> docsFound = [];

      // Query collections where ORDER_NUMBER may be stored
      final collectionsToSearch = [
        'CUSTOMER_CARE_LOGS',
        'CUSTOMER_LOGS',
        'PHONE_ORDERS',
        'TICKETS',
        'SERVICE_REQUEST',
      ];

      for (final collection in collectionsToSearch) {
        try {
          // Exact match
          final snap = await FirebaseFirestore.instance
              .collection(collection)
              .where('ORDER_NUMBER', isEqualTo: queryText)
              .get();
          for (final doc in snap.docs) {
            if (!docsFound.any((d) => d['_docId'] == doc.id)) {
              final data = doc.data();
              data['_sourceCollection'] = collection;
              data['_docId'] = doc.id;
              docsFound.add(data);
            }
          }
        } catch (_) {}
      }

      // If documents point to ACTIVE_LOG_ID, DOC_ID, or TICKET_ID, also fetch those linked records
      final Set<String> linkedIdsToFetch = {};
      for (final doc in docsFound) {
        final activeLogId = doc['ACTIVE_LOG_ID']?.toString().trim();
        if (activeLogId != null &&
            activeLogId.isNotEmpty &&
            activeLogId != '-' &&
            !docsFound.any((d) => d['_docId'] == activeLogId)) {
          linkedIdsToFetch.add(activeLogId);
        }
        final docId = doc['DOC_ID']?.toString().trim();
        if (docId != null &&
            docId.isNotEmpty &&
            docId != '-' &&
            !docsFound.any((d) => d['_docId'] == docId)) {
          linkedIdsToFetch.add(docId);
        }
        final ticketId = doc['TICKET_ID']?.toString().trim();
        if (ticketId != null &&
            ticketId.isNotEmpty &&
            ticketId != '-' &&
            !docsFound.any((d) => d['_docId'] == ticketId)) {
          linkedIdsToFetch.add(ticketId);
        }
      }

      for (final id in linkedIdsToFetch) {
        for (final col in [
          'CUSTOMER_CARE_LOGS',
          'CUSTOMER_LOGS',
          'TICKETS',
          'SERVICE_REQUEST',
          'PHONE_ORDERS',
        ]) {
          try {
            final snap = await FirebaseFirestore.instance
                .collection(col)
                .doc(id)
                .get();
            if (snap.exists && snap.data() != null) {
              if (!docsFound.any((d) => d['_docId'] == snap.id)) {
                final d = snap.data()!;
                d['_sourceCollection'] = col;
                d['_docId'] = snap.id;
                docsFound.add(d);
              }
            }
          } catch (_) {}
        }
      }

      if (docsFound.isEmpty) {
        setState(() {
          _isLoading = false;
          _errorMessage =
              "No logs or order records found for order number '$queryText'.";
        });
        return;
      }

      // Sort documents by creation timestamp
      docsFound.sort((a, b) {
        final tA = _extractTimestamp(a);
        final tB = _extractTimestamp(b);
        if (tA == null && tB == null) return 0;
        if (tA == null) return -1;
        if (tB == null) return 1;
        return tA.compareTo(tB);
      });

      // Build events list
      final builtEvents = _buildTimelineEvents(docsFound, queryText);

      // Select primary display order (prioritize completed doc, or latest)
      Map<String, dynamic> primary = docsFound.last;
      for (final d in docsFound) {
        if (_isDocCompleted(d)) {
          primary = d;
          break;
        }
      }

      setState(() {
        _matchedDocs = docsFound;
        _primaryOrderData = primary;
        _events = builtEvents;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = "Failed to trace order: $e";
      });
    }
  }

  DateTime? _extractTimestamp(Map<String, dynamic> data) {
    for (final key in [
      'CREATED_AT',
      'ADDED_DATE',
      'ADDED_BY_DATE',
      'DATE',
      'COMPLETED_BY_DATE',
      'COMPLETED_DATE',
      'TASK_COMPLETED_BY_DATE',
      'DELIVERY_DATE',
    ]) {
      final val = data[key];
      if (val is Timestamp) return val.toDate();
      if (val is DateTime) return val;
      if (val is String && val.trim().isNotEmpty && val != '-') {
        final parsed = DateTime.tryParse(val);
        if (parsed != null) return parsed;
      }
    }
    return null;
  }

  String _formatDateTime(dynamic val) {
    if (val == null) return "-";
    if (val is Timestamp) {
      return DateFormat('dd MMM yyyy, hh:mm a').format(val.toDate());
    }
    if (val is DateTime) {
      return DateFormat('dd MMM yyyy, hh:mm a').format(val);
    }
    if (val is String && val.trim().isNotEmpty && val != '-') {
      final dt = DateTime.tryParse(val);
      if (dt != null) {
        return DateFormat('dd MMM yyyy, hh:mm a').format(dt);
      }
      return val;
    }
    return "-";
  }

  bool _isDocCompleted(Map<String, dynamic> doc) {
    // 1. Explicit completion timestamps or dates
    if (doc['COMPLETED_DATE'] != null ||
        doc['COMPLETED_BY_DATE'] != null ||
        doc['TASK_COMPLETED_BY_DATE'] != null ||
        doc['COMPLETED_DATE_MILLI'] != null) {
      return true;
    }

    // 2. Explicit completed by staff
    final completedBy = (doc['COMPLETED_BY_NAME'] ??
            doc['COMPLETED_BY'] ??
            doc['COMPLETED_BY_ID'] ??
            '')
        .toString()
        .trim();
    if (completedBy.isNotEmpty &&
        completedBy != '-' &&
        completedBy != 'null' &&
        completedBy != '[]') {
      return true;
    }

    // 3. Status fields across all modules
    final statusFields = [
      doc['STATUS'],
      doc['CALL_TYPE_STATUS'],
      doc['CALLED_STATUS'],
      doc['SHIFTED_STATUS'],
      doc['PHONE_ORDER_STATUS'],
      doc['DELIVERY_STATUS'],
      doc['CUSTOMER_STATUS'],
      doc['RETURN_STATUS'],
      doc['OTHER_CALL_STATUS'],
      doc['REQUEST_STATUS'],
      doc['COMPLAINT_STATUS'],
      doc['VACATION_STATUS'],
      doc['PHONE_ORDER_PAYMENT_STATUS'],
    ];

    for (final val in statusFields) {
      if (val == null) continue;
      final s = val.toString().trim().toUpperCase();
      if (s == 'COMPLETED' ||
          s == 'DELIVERED' ||
          s == 'RESOLVED' ||
          s == 'VERIFIED' ||
          s == 'CLOSED') {
        return true;
      }
    }

    return false;
  }

  bool _isDocCancelled(Map<String, dynamic> doc) {
    if (doc['CANCELLED_DATE'] != null) return true;
    final statusFields = [
      doc['STATUS'],
      doc['CALL_TYPE_STATUS'],
      doc['PHONE_ORDER_STATUS'],
      doc['CUSTOMER_STATUS'],
      doc['SHIFTED_STATUS'],
      doc['CALLED_STATUS'],
    ];
    for (final val in statusFields) {
      if (val != null && val.toString().trim().toUpperCase() == 'CANCELLED') {
        return true;
      }
    }
    return false;
  }

  String _getOverallOrderStatus(List<Map<String, dynamic>> allDocs) {
    // If any document in the order trail is completed, the order is COMPLETED
    if (allDocs.any((d) => _isDocCompleted(d))) {
      return 'COMPLETED';
    }
    // If any document in the order trail is cancelled
    if (allDocs.any((d) => _isDocCancelled(d))) {
      return 'CANCELLED';
    }
    // Otherwise resolve the status from the latest document
    if (allDocs.isNotEmpty) {
      return _resolveDocStatus(allDocs.last);
    }
    return 'PENDING';
  }

  String _resolveDocStatus(Map<String, dynamic> doc) {
    if (_isDocCompleted(doc)) return 'COMPLETED';
    if (_isDocCancelled(doc)) return 'CANCELLED';

    final candidates = [
      doc['STATUS'],
      doc['CALL_TYPE_STATUS'],
      doc['CALLED_STATUS'],
      doc['SHIFTED_STATUS'],
      doc['PHONE_ORDER_STATUS'],
      doc['DELIVERY_STATUS'],
      doc['CUSTOMER_STATUS'],
      doc['RETURN_STATUS'],
      doc['OTHER_CALL_STATUS'],
      doc['REQUEST_STATUS'],
      doc['VACATION_STATUS'],
    ];

    for (final c in candidates) {
      if (c == null) continue;
      final s = c.toString().trim().toUpperCase();
      if (s == 'COMPLETED' ||
          s == 'DELIVERED' ||
          s == 'RESOLVED' ||
          s == 'ACTIVE') {
        return s;
      }
    }

    for (final c in candidates) {
      if (c == null) continue;
      final s = c.toString().trim().toUpperCase();
      if (s == 'RESCHEDULED' || s == 'RESCHEDULE') {
        return 'RESCHEDULED';
      }
    }

    final ackStatus =
        (doc['ACKNOWLEDGMENT_STATUS'] ?? '').toString().trim().toUpperCase();
    if (ackStatus == 'REJECTED') {
      return 'REJECTED';
    }

    for (final c in candidates) {
      if (c == null) continue;
      final s = c.toString().trim().toUpperCase();
      if (s.isNotEmpty && s != '-' && s != 'NULL' && s != '[]') {
        if (s == 'REASSIGNED' || s == 'REQUESTED') return 'ASSIGNED';
        return s;
      }
    }

    return 'PENDING';
  }

  String _formatStaffDisplay(dynamic val, [dynamic idVal]) {
    String name = "";
    if (val != null) {
      if (val is List) {
        final list = val
            .map((e) => e?.toString().trim() ?? '')
            .where((e) => e.isNotEmpty && e != '-' && e != 'null' && e != '[]')
            .toList();
        name = list.join(', ');
      } else {
        final s = val.toString().trim();
        if (s.isNotEmpty && s != '-' && s != 'null' && s != '[]') {
          name = s;
        }
      }
    }
    String id = "";
    if (idVal != null) {
      if (idVal is List) {
        final list = idVal
            .map((e) => e?.toString().trim() ?? '')
            .where((e) => e.isNotEmpty && e != '-' && e != 'null' && e != '[]')
            .toList();
        id = list.join(', ');
      } else {
        final s = idVal.toString().trim();
        if (s.isNotEmpty && s != '-' && s != 'null' && s != '[]') {
          id = s;
        }
      }
    }

    if (name.isNotEmpty && id.isNotEmpty) {
      return "$name ($id)";
    }
    if (name.isNotEmpty) return name;
    if (id.isNotEmpty) return "Staff ID: $id";
    return "-";
  }

  List<OrderTraceEvent> _buildTimelineEvents(
      List<Map<String, dynamic>> docs, String orderNum) {
    final List<OrderTraceEvent> list = [];

    for (int i = 0; i < docs.length; i++) {
      final doc = docs[i];
      final isFirst = i == 0;
      final iterationNumber = i + 1;

      final createdAt = _extractTimestamp(doc);
      final createdStr = _formatDateTime(
          doc['CREATED_AT'] ?? doc['ADDED_DATE'] ?? doc['DATE']);

      final callType = (doc['CALL_TYPE'] ?? doc['CALLTYPE'] ?? 'Order')
          .toString()
          .toUpperCase();
      final addedBy = doc['ADDED_BY_NAME'] ?? doc['ADDED_BY'] ?? '-';
      final customerName = doc['CUSTOMER_NAME'] ?? '-';
      final customerId = doc['CUSTOMER_ID'] ?? doc['CUSTOMER_CODE'] ?? '-';
      final customerPhone = doc['CUSTOMER_PHONE'] ??
          doc['CUSTOMER_WHATSAP'] ??
          (doc['CUSTOMER_PHONE_NUMBERS'] is List &&
                  (doc['CUSTOMER_PHONE_NUMBERS'] as List).isNotEmpty
              ? doc['CUSTOMER_PHONE_NUMBERS'][0]
              : '-');
      final region = doc['REGION'] ?? doc['ADDED_BY_REGION'] ?? '-';
      final route =
          doc['ROUTE_NUMBER'] ?? doc['ADDED_BY_ROUTE_NUMBER'] ?? '-';
      final customerMessage =
          doc['CUSTOMER_MESSAGE'] ?? doc['COMPLAINT_BRIEF'] ?? '-';
      final address =
          "${doc['BUILDING_NAME'] ?? ''} ${doc['FLOOR'] != null ? 'Floor ${doc['FLOOR']}' : ''} ${doc['ROOM_NUMBER'] != null ? 'Room ${doc['ROOM_NUMBER']}' : ''}"
              .trim();

      // 1. Initial Creation or Reassignment Step
      if (isFirst) {
        list.add(OrderTraceEvent(
          title: "Order Created (#$orderNum)",
          subtitle: "Received via $callType",
          timestamp: createdAt,
          formattedTime: createdStr,
          icon: Icons.receipt_long,
          iconColor: const Color(0xFF2C3F9D),
          badgeColor: const Color(0xFF2C3F9D).withOpacity(0.12),
          badgeText: "Iteration #1",
          details: {
            "Customer": "$customerName ($customerId)",
            "Phone": customerPhone.toString(),
            "Agent": addedBy.toString(),
            "Region / Route": "Region $region | Route $route",
            if (address.isNotEmpty) "Address": address,
            if (customerMessage != '-' && customerMessage.isNotEmpty)
              "Note / Message": customerMessage.toString(),
            "Source Collection": doc['_sourceCollection'] ?? '-',
          },
        ));
      } else {
        list.add(OrderTraceEvent(
          title: "Order Reassigned (#$orderNum)",
          subtitle: "Task Iteration #$iterationNumber Created",
          timestamp: createdAt,
          formattedTime: createdStr,
          icon: Icons.replay,
          iconColor: const Color(0xFFE65100),
          badgeColor: const Color(0xFFE65100).withOpacity(0.12),
          badgeText: "Iteration #$iterationNumber",
          details: {
            "Reassigned Via": doc['_sourceCollection'] ?? '-',
            "Agent": addedBy.toString(),
            "Customer": "$customerName ($customerId)",
            if (customerMessage != '-' && customerMessage.isNotEmpty)
              "Note": customerMessage.toString(),
          },
        ));
      }

      // 2. Assignment Event
      final staffFormatted = _formatStaffDisplay(
        doc['ASSIGNED_STAFF_NAME'] ??
            doc['ASSIGNED_EXECUTIVE_STAFF_NAME'] ??
            doc['ASSIGNED_STAFF'] ??
            doc['ASSIGNED_TO'],
        doc['ASSIGNED_STAFF_ID'] ??
            doc['ASSIGNED_EXECUTIVE_STAFF_ID'] ??
            doc['ASSIGNED_TO_ID'],
      );
      final assignedBy = doc['ASSIGNED_BY'] ??
          doc['REQUESTED_TYPE_NAME'] ??
          doc['SALES_MANAGER_NAME'] ??
          '-';
      final assignedAt = _formatDateTime(
          doc['ASSIGNED_AT'] ?? doc['REQUESTED_DATE'] ?? doc['CREATED_AT']);

      if (staffFormatted != '-' && staffFormatted.isNotEmpty) {
        list.add(OrderTraceEvent(
          title: "Assigned to Staff (Iteration #$iterationNumber)",
          subtitle: "Dispatched to field personnel",
          timestamp: _extractTimestamp(doc),
          formattedTime: assignedAt,
          icon: Icons.person_pin,
          iconColor: Colors.blue.shade700,
          badgeColor: Colors.blue.shade50,
          badgeText: "Assigned",
          details: {
            "Staff": staffFormatted,
            "Assigned By": assignedBy.toString(),
            "Route": route.toString(),
          },
        ));
      }

      // 3. Acknowledgment / Rejection Event
      final ackStatus =
          (doc['ACKNOWLEDGMENT_STATUS'] ?? '').toString().trim().toUpperCase();
      final ackBy = doc['ACKNOWLEDGED_BY'] ?? '-';
      final ackAt = _formatDateTime(doc['ACKNOWLEDGED_AT']);
      final rejRemark = doc['REJECTION_REMARK'] ?? doc['REASON'] ?? '-';

      if (ackStatus == 'REJECTED') {
        list.add(OrderTraceEvent(
          title: "Task Rejected by Staff (Iteration #$iterationNumber)",
          subtitle: "Returned to Sales Manager for Reassignment",
          formattedTime: ackAt != '-' ? ackAt : createdStr,
          icon: Icons.cancel,
          iconColor: const Color(0xFFC62828),
          badgeColor: const Color(0xFFC62828).withOpacity(0.12),
          badgeText: "REJECTED",
          isAlert: true,
          details: {
            "Rejected Staff": ackBy.toString(),
            "Rejection Reason": rejRemark.toString(),
            "Rejection Time": ackAt,
          },
        ));
      } else if (ackStatus == 'ACCEPTED' || ackStatus == 'APPROVED') {
        list.add(OrderTraceEvent(
          title: "Task Accepted (Iteration #$iterationNumber)",
          subtitle: "Accepted by assigned staff",
          formattedTime: ackAt != '-' ? ackAt : createdStr,
          icon: Icons.check_circle,
          iconColor: const Color(0xFF4CAF50),
          badgeColor: const Color(0xFF4CAF50).withOpacity(0.12),
          badgeText: "ACCEPTED",
          isSuccess: true,
          details: {
            "Accepted Staff": ackBy.toString(),
            "Accepted Time": ackAt,
          },
        ));
      }

      // 4. Reschedule Event
      final reschedDate = doc['RESCHEDULED_DATE'] ??
          doc['PHONE_ORDER_RESCHEDULED_DATE'] ??
          doc['RescheduledByDate'];
      if (reschedDate != null && reschedDate.toString().trim() != '-') {
        final reschedBy = doc['RESCHEDULED_BY_NAME'] ??
            doc['RESCHEDULED_BY'] ??
            '-';
        final reschedAt = _formatDateTime(
            doc['RESCHEDULED_BY_DATE'] ?? doc['PHONE_ORDER_RESCHEDULED_DATE_TIME']);
        list.add(OrderTraceEvent(
          title: "Order Rescheduled",
          subtitle: "New delivery scheduled",
          formattedTime: reschedAt,
          icon: Icons.schedule,
          iconColor: const Color(0xFF78909C),
          badgeColor: const Color(0xFF78909C).withOpacity(0.12),
          badgeText: "RESCHEDULED",
          details: {
            "New Scheduled Date": reschedDate.toString(),
            "Rescheduled By": reschedBy.toString(),
            if (doc['REASON'] != null) "Reason": doc['REASON'].toString(),
          },
        ));
      }

      // 5. Cancellation Event
      if (_isDocCancelled(doc)) {
        final cancelDate = _formatDateTime(doc['CANCELLED_DATE']);
        final cancelBy = doc['CANCELLED_BY_NAME'] ?? doc['CANCELLED_BY'] ?? '-';
        final cancelReason =
            doc['CANCELLATION_REASON'] ?? doc['REASON'] ?? '-';
        list.add(OrderTraceEvent(
          title: "Order Cancelled",
          subtitle: "Order terminated",
          formattedTime: cancelDate,
          icon: Icons.remove_circle_outline,
          iconColor: Colors.red.shade900,
          badgeColor: Colors.red.shade100,
          badgeText: "CANCELLED",
          isAlert: true,
          details: {
            "Cancelled By": cancelBy.toString(),
            "Cancellation Reason": cancelReason.toString(),
            "Cancelled Date": cancelDate,
          },
        ));
      }

      // 6. Completion / Delivery Event
      if (_isDocCompleted(doc)) {
        final compDate = _formatDateTime(
            doc['COMPLETED_DATE'] ??
            doc['COMPLETED_BY_DATE'] ??
            doc['TASK_COMPLETED_BY_DATE'] ??
            doc['DELIVERY_DATE']);
        final compBy = doc['COMPLETED_BY_NAME'] ??
            doc['COMPLETED_BY'] ??
            doc['ASSIGNED_STAFF_NAME'] ??
            '-';
        final compPhone = doc['COMPLETED_BY_PHONE'] ?? '-';
        final deliveryTime = doc['DELIVERY_TIME']?.toString() ?? '-';

        list.add(OrderTraceEvent(
          title: "Order Completed / Fulfilled (Iteration #$iterationNumber)",
          subtitle: "Task successfully executed & completed",
          formattedTime: compDate != '-' ? compDate : createdStr,
          icon: Icons.task_alt,
          iconColor: const Color(0xFF2E7D32),
          badgeColor: const Color(0xFF2E7D32).withOpacity(0.15),
          badgeText: "COMPLETED",
          isSuccess: true,
          details: {
            "Fulfilled By": compBy.toString(),
            if (compPhone != '-' && compPhone.isNotEmpty)
              "Staff Phone": compPhone.toString(),
            if (deliveryTime != '-' && deliveryTime.isNotEmpty)
              "Delivery Time": deliveryTime,
            "Completed At": compDate != '-' ? compDate : createdStr,
            "Collection": doc['_sourceCollection'] ?? '-',
          },
        ));
      }
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final dialogWidth = (size.width * 0.75).clamp(650.0, 1100.0);
    final dialogHeight = (size.height * 0.85).clamp(500.0, 850.0);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Container(
        width: dialogWidth,
        height: dialogHeight,
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Bar
            _buildDialogHeader(context),
            const SizedBox(height: 16),

            // Search Bar & Controls
            _buildSearchBar(),
            const SizedBox(height: 16),

            // Content Area
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: Color(0xFF2C3F9D)),
                          SizedBox(height: 16),
                          Text(
                            "Tracing Order Lifecycle & Road Map...",
                            style: TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    )
                  : _errorMessage != null
                      ? _buildEmptyOrErrorState()
                      : _primaryOrderData == null
                          ? _buildInitialPrompt()
                          : _buildRoadmapContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDialogHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF2C3F9D).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.route,
                color: Color(0xFF2C3F9D),
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Order Trace Road Map",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF111111),
                  ),
                ),
                Text(
                  "Trace end-to-end lifecycle, assignments, and audit logs by order number",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: const Color(0xFF757575),
                  ),
                ),
              ],
            ),
          ],
        ),
        IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close, color: Colors.grey),
          splashRadius: 20,
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Color(0xFF2C3F9D), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _orderNumberController,
              focusNode: _searchFocus,
              decoration: const InputDecoration(
                hintText: "Enter Order Number to Trace (e.g. SL1H60G)...",
                hintStyle: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
                border: InputBorder.none,
                isDense: true,
              ),
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF111111),
              ),
              onSubmitted: (val) => _traceOrder(val),
            ),
          ),
          if (_orderNumberController.text.isNotEmpty)
            IconButton(
              onPressed: () {
                _orderNumberController.clear();
                setState(() {
                  _events = [];
                  _matchedDocs = [];
                  _primaryOrderData = null;
                  _errorMessage = null;
                });
              },
              icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
              splashRadius: 18,
            ),
          const SizedBox(width: 8),
          ElevatedButton.icon(
            onPressed: () => _traceOrder(_orderNumberController.text),
            icon: const Icon(Icons.navigation, size: 16, color: Colors.white),
            label: Text(
              "Trace Order",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2C3F9D),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInitialPrompt() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_outlined, size: 56, color: Colors.grey.shade400),
          const SizedBox(height: 12),
          Text(
            "Enter an order number above to trace its entire road map",
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "You can trace order assignments, rejections, reassignments, and fulfillment stages.",
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyOrErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.info_outline, size: 50, color: Colors.orange.shade700),
            const SizedBox(height: 14),
            Text(
              _errorMessage ?? "No records found.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF333333),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoadmapContent() {
    final order = _primaryOrderData!;
    final orderNumber = order['ORDER_NUMBER'] ??
        _orderNumberController.text.trim();
    final customerName = order['CUSTOMER_NAME'] ?? '-';
    final customerId = order['CUSTOMER_ID'] ?? order['CUSTOMER_CODE'] ?? '-';
    final customerPhone = order['CUSTOMER_PHONE'] ??
        order['CUSTOMER_WHATSAP'] ??
        '-';
    final callType = (order['CALL_TYPE'] ?? 'Order').toString();
    final ackStatus =
        (order['ACKNOWLEDGMENT_STATUS'] ?? '').toString().toUpperCase();

    // Determine overall status across all documents in this order trail
    final overallStatus = _getOverallOrderStatus(_matchedDocs);
    final isCompleted = overallStatus == 'COMPLETED';
    final isCancelled = overallStatus == 'CANCELLED';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Summary Card
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F7FF),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFD6DEFA)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C3F9D),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.receipt,
                              color: Colors.white, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            "#$orderNumber",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 6),
                          InkWell(
                            onTap: () {
                              Clipboard.setData(
                                  ClipboardData(text: orderNumber.toString()));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Order number copied!"),
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            },
                            child: const Icon(Icons.copy,
                                color: Colors.white70, size: 13),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$customerName ($customerId)",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: const Color(0xFF111111),
                          ),
                        ),
                        Text(
                          "Phone: $customerPhone | Region: ${order['REGION'] ?? '-'} | Route: ${order['ROUTE_NUMBER'] ?? '-'}",
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: const Color(0xFF555555),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Text(
                      callType.toUpperCase(),
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue.shade800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (ackStatus == 'REJECTED' && !isCompleted)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.shade300),
                      ),
                      child: Text(
                        "REJECTED",
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.red.shade700,
                        ),
                      ),
                    ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? const Color(0xFF2E7D32)
                          : isCancelled
                              ? const Color(0xFFC62828)
                              : const Color(0xFF2C3F9D),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      overallStatus,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Stages Stepper Progress
        _buildStageStepper(overallStatus, ackStatus, _matchedDocs.length),
        const SizedBox(height: 16),

        // Timeline Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Chronological Road Map Events (${_events.length} tracked)",
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF222222),
              ),
            ),
            Text(
              "Found ${_matchedDocs.length} associated database log(s)",
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: const Color(0xFF757575),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Interactive Timeline Scrollable View
        Expanded(
          child: ListView.builder(
            itemCount: _events.length,
            itemBuilder: (context, index) {
              final event = _events[index];
              final isLast = index == _events.length - 1;
              return _buildTimelineTile(event, isLast, index);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStageStepper(
      String overallStatus, String ackStatus, int iterationsCount) {
    final isCompleted = overallStatus == 'COMPLETED';
    final isCancelled = overallStatus == 'CANCELLED';

    final stages = [
      {"title": "1. Created", "done": true, "isAlert": false, "isCurrent": false},
      {"title": "2. Assigned", "done": true, "isAlert": false, "isCurrent": false},
      {
        "title": iterationsCount > 1
            ? "3. Reassigned ($iterationsCount)"
            : "3. Acknowledged",
        "done": ackStatus != 'PENDING' || iterationsCount > 1 || isCompleted,
        "isAlert": ackStatus == 'REJECTED' && iterationsCount <= 1 && !isCompleted,
        "isCurrent": false,
      },
      {
        "title": "4. In Progress",
        "done": isCompleted,
        "isAlert": false,
        "isCurrent": !isCompleted && !isCancelled && (ackStatus != 'REJECTED' || iterationsCount > 1),
      },
      {
        "title": isCancelled ? "5. Cancelled" : "5. Completed",
        "done": isCompleted,
        "isAlert": isCancelled,
        "isCurrent": false,
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: stages.asMap().entries.map((entry) {
          final idx = entry.key;
          final s = entry.value;
          final isDone = s['done'] == true;
          final isAlert = s['isAlert'] == true;
          final isCurrent = s['isCurrent'] == true;
          final isLast = idx == stages.length - 1;

          final Color circleColor = isAlert
              ? Colors.red.shade600
              : isDone
                  ? const Color(0xFF4CAF50)
                  : isCurrent
                      ? const Color(0xFF2C3F9D)
                      : Colors.grey.shade300;

          final IconData icon = isAlert
              ? Icons.cancel
              : isDone
                  ? Icons.check
                  : isCurrent
                      ? Icons.play_arrow
                      : Icons.circle;

          return Expanded(
            child: Row(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: circleColor,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      icon,
                      size: isCurrent ? 14 : 12,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    s['title'] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight:
                          (isDone || isCurrent) ? FontWeight.w600 : FontWeight.w400,
                      color: isAlert
                          ? Colors.red.shade700
                          : isDone
                              ? const Color(0xFF2E7D32)
                              : isCurrent
                                  ? const Color(0xFF2C3F9D)
                                  : Colors.grey.shade500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (!isLast)
                  Container(
                    width: 16,
                    height: 2,
                    color: isDone
                        ? const Color(0xFF4CAF50)
                        : Colors.grey.shade300,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                  ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTimelineTile(OrderTraceEvent event, bool isLast, int index) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Line & Dot Indicator
          SizedBox(
            width: 40,
            child: Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: event.badgeColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: event.iconColor.withOpacity(0.4),
                      width: 2,
                    ),
                  ),
                  child: Icon(event.icon, size: 16, color: event.iconColor),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: Colors.grey.shade300,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          // Right Event Card
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: event.isAlert
                    ? Colors.red.shade50.withOpacity(0.6)
                    : event.isSuccess
                        ? Colors.green.shade50.withOpacity(0.5)
                        : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: event.isAlert
                      ? Colors.red.shade200
                      : event.isSuccess
                          ? Colors.green.shade200
                          : Colors.grey.shade200,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            event.title,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: event.isAlert
                                  ? Colors.red.shade800
                                  : const Color(0xFF1E1E1E),
                            ),
                          ),
                          if (event.badgeText != null) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: event.badgeColor,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                event.badgeText!,
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: event.iconColor,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.access_time,
                              size: 12, color: Colors.grey.shade600),
                          const SizedBox(width: 4),
                          Text(
                            event.formattedTime,
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    event.subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                    ),
                  ),

                  // Detail Pills / Table
                  if (event.details.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade100),
                      ),
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 6,
                        children: event.details.entries.map((entry) {
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "${entry.key}: ",
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF555555),
                                ),
                              ),
                              Text(
                                entry.value,
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF111111),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
