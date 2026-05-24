import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';



class PhoneOrderAutoFixPage extends StatefulWidget {
  const PhoneOrderAutoFixPage({super.key});

  @override
  State<PhoneOrderAutoFixPage> createState() => _PhoneOrderAutoFixPageState();
}

class _PhoneOrderAutoFixPageState extends State<PhoneOrderAutoFixPage>
    with SingleTickerProviderStateMixin {
  // ── Firestore ──────────────────────────────────────────────────
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ── Stream subscription ────────────────────────────────────────
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _subscription;

  // ── State lists ────────────────────────────────────────────────
  /// Orders that are missing ORDER_BY_ID (need fix)
  final List<Map<String, dynamic>> _pendingFix = [];

  /// Orders that were successfully updated in this session
  final List<Map<String, dynamic>> _fixedOrders = [];

  /// Doc IDs currently being processed (to show spinner per card)
  final Set<String> _processingIds = {};

  /// Doc IDs already processed in this session (avoid double-processing)
  final Set<String> _processedIds = {};

  // ── Tab controller ─────────────────────────────────────────────
  late TabController _tabController;

  // ── Stats ──────────────────────────────────────────────────────
  int _totalProcessed = 0;
  bool _isListening = false;

  // ══════════════════════════════════════════════════════════════
  //  LIFECYCLE
  // ══════════════════════════════════════════════════════════════

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _startStream();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  // ══════════════════════════════════════════════════════════════
  //  STREAM – PHONE_ORDERS (Customer Care, ORDER_BY_ID missing)
  // ══════════════════════════════════════════════════════════════

  void _startStream() {
    setState(() => _isListening = true);

    // Stream: Customer Care-ൽ നിന്ന് add ചെയ്ത orders,
    // ORDER_BY_ID field ഇല്ലാത്തവ / empty ആയവ fetch ചെയ്യുന്നു.
    //
    // NOTE: Firestore-ൽ "field does not exist" directly query
    // ചെയ്യാൻ പറ്റില്ല. അതുകൊണ്ട് ADDED_ADMIN_TYPE == "Customer Care"
    // filter ഉപയോഗിക്കുന്നു. ORDER_BY_ID check code-ൽ ചെയ്യുന്നു.

    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day, 0, 0, 0);
    final todayEnd   = DateTime(now.year, now.month, now.day, 23, 59, 59);

    _subscription = _db
        .collection("PHONE_ORDERS")
        .where("ADDED_ADMIN_TYPE", isEqualTo: "Customer Care")
        // .where("ORDER_BY_ID", isNull: true)
        .where("ADDED_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(todayStart))
        .where("ADDED_DATE", isLessThanOrEqualTo: Timestamp.fromDate(todayEnd))
        .orderBy("ADDED_DATE", descending: true)
        .snapshots()
        .listen(
      _onPhoneOrdersSnapshot,
      onError: (e) {
        debugPrint("Stream error: $e");
        _showSnackBar("Stream error: $e", isError: true);
      },
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  SNAPSHOT HANDLER
  // ══════════════════════════════════════════════════════════════

  Future<void> _onPhoneOrdersSnapshot(
      QuerySnapshot<Map<String, dynamic>> snapshot) async {
    // snapshot.docChanges ഉപയോഗിക്കുന്നു – already processed docs
    // വീണ്ടും process ചെയ്യില്ല.
    for (final change in snapshot.docChanges) {
      final doc = change.doc;
      final docId = doc.id;
      final data = doc.data();
      if (data == null) continue;

      final orderById = data['ORDER_BY_ID'];
      final bool isMissingId =
          orderById == null || orderById.toString().trim().isEmpty;

      if (change.type == DocumentChangeType.added ||
          change.type == DocumentChangeType.modified) {
        if (isMissingId) {
          // ── Pending list-ൽ add ചെയ്യുക (duplicate ഒഴിവാക്കുക) ──
          if (mounted) {
            setState(() {
              _pendingFix.removeWhere((e) => e['DOC_ID'] == docId);
              _pendingFix.insert(0, {...data, '_docId': docId});
            });
          }

          // ── Auto-fix trigger (once per docId) ──────────────────
          if (!_processedIds.contains(docId)) {
            _processedIds.add(docId);
            await _fixOrderById(docId, data);
          }
        } else {
          // ORDER_BY_ID ഉണ്ട് → pending list-ൽ നിന്ന് remove ചെയ്യുക
          if (mounted) {
            setState(() {
              _pendingFix.removeWhere((e) => e['_docId'] == docId);
            });
          }
        }
      }
    }
  }

  // ══════════════════════════════════════════════════════════════
  //  CORE FIX LOGIC
  //  ASSIGNED_ROUTE + REGION_ID → STAFF_DETAILS → STAFF_ID
  //  → PHONE_ORDERS doc update
  // ══════════════════════════════════════════════════════════════

  Future<void> _fixOrderById(
      String docId, Map<String, dynamic> orderData) async {
    final route = orderData['ASSIGNED_ROUTE']?.toString() ?? '';
    final regionId = orderData['REGION_ID']?.toString() ?? '';

    if (route.isEmpty || regionId.isEmpty) {
      debugPrint("[$docId] ASSIGNED_ROUTE or REGION_ID empty – skipping");
      return;
    }

    // Processing indicator കാണിക്കുക
    if (mounted) setState(() => _processingIds.add(docId));

    try {
      // ── Step 1: STAFF_DETAILS-ൽ Salesman കണ്ടെത്തുക ──────────
      final staffQuery = await _db
          .collection("STAFF_DETAILS")
          .where("STAFF_ROUTE", arrayContains: route)
          .where("STAFF_REGION_ID", isEqualTo: regionId)
          .where("STAFF_JOB_ROLE", isEqualTo: "Salesman")
          .limit(1)
          .get();

      if (staffQuery.docs.isEmpty) {
        debugPrint(
            "[$docId] No Salesman found for route=$route regionId=$regionId");
        if (mounted) setState(() => _processingIds.remove(docId));
        return;
      }

      final staffData = staffQuery.docs.first.data();
      final staffId = staffData['STAFF_ID']?.toString() ?? '';
      final staffName = staffData['STAFF_NAME']?.toString() ?? '';

      if (staffId.isEmpty) {
        debugPrint("[$docId] STAFF_ID empty in STAFF_DETAILS");
        if (mounted) setState(() => _processingIds.remove(docId));
        return;
      }

      // ── Step 2: PHONE_ORDERS doc update (merge: true) ─────────
      // merge: true → existing fields delete ആകില്ല
      await _db.collection("PHONE_ORDERS").doc(docId).set(
        {
          'ORDER_BY_ID': staffId,
          'ORDER_BY_NAME': staffName, // optional: name-ഉം update ചെയ്യുക
        },
        SetOptions(merge: true),
      );

      debugPrint("[$docId] ✅ ORDER_BY_ID updated → $staffId ($staffName)");

      // ── Step 3: Fixed list-ൽ add ചെയ്യുക ──────────────────────
      if (mounted) {
        setState(() {
          _processingIds.remove(docId);
          _pendingFix.removeWhere((e) => e['_docId'] == docId);
          _fixedOrders.removeWhere((e) => e['_docId'] == docId);
          _fixedOrders.insert(0, {
            ...orderData,
            '_docId': docId,
            '_fixedStaffId': staffId,
            '_fixedStaffName': staffName,
          });
          _totalProcessed++;
        });
      }
    } catch (e) {
      debugPrint("[$docId] Fix error: $e");
      if (mounted) {
        setState(() => _processingIds.remove(docId));
        _showSnackBar("Fix failed for $docId: $e", isError: true);
      }
    }
  }

  // ══════════════════════════════════════════════════════════════
  //  UI HELPERS
  // ══════════════════════════════════════════════════════════════

  void _showSnackBar(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  BUILD
  // ══════════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildStatsBar(),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPendingList(),
                _buildFixedList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── AppBar ────────────────────────────────────────────────────

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF1A237E),
      elevation: 0,
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Phone Orders – Auto Fix",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "ORDER_BY_ID Auto Updater",
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
      actions: [
        // Stream status indicator
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: _isListening ? Colors.greenAccent : Colors.red,
                  shape: BoxShape.circle,
                  boxShadow: _isListening
                      ? [
                    BoxShadow(
                      color: Colors.greenAccent.withOpacity(0.6),
                      blurRadius: 6,
                      spreadRadius: 2,
                    )
                  ]
                      : [],
                ),
              ),
              const SizedBox(width: 6),
              Text(
                _isListening ? "LIVE" : "OFF",
                style: TextStyle(
                  color: _isListening ? Colors.greenAccent : Colors.red,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Stats Bar ─────────────────────────────────────────────────

  Widget _buildStatsBar() {
    return Container(
      color: const Color(0xFF1A237E),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Row(
        children: [
          _statChip(
            icon: Icons.pending_actions,
            label: "Pending",
            value: _pendingFix.length.toString(),
            color: Colors.orange,
          ),
          const SizedBox(width: 12),
          _statChip(
            icon: Icons.check_circle,
            label: "Fixed",
            value: _fixedOrders.length.toString(),
            color: Colors.greenAccent,
          ),
          const SizedBox(width: 12),
          _statChip(
            icon: Icons.autorenew,
            label: "Processing",
            value: _processingIds.length.toString(),
            color: Colors.lightBlueAccent,
          ),
        ],
      ),
    );
  }

  Widget _statChip({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    label,
                    style: const TextStyle(color: Colors.white60, fontSize: 10),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Tab Bar ───────────────────────────────────────────────────

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        labelColor: const Color(0xFF1A237E),
        unselectedLabelColor: Colors.grey,
        indicatorColor: const Color(0xFF1A237E),
        indicatorWeight: 3,
        tabs: [
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.pending_actions, size: 16),
                const SizedBox(width: 6),
                Text("Pending Fixsss (${_pendingFix.length})"),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle_outline, size: 16),
                const SizedBox(width: 6),
                Text("Fixed (${_fixedOrders.length})"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  LIST 1 – PENDING FIX
  // ══════════════════════════════════════════════════════════════

  Widget _buildPendingList() {
    if (_pendingFix.isEmpty) {
      return _emptyState(
        icon: Icons.check_circle_outline,
        title: "എല്ലാ Orders-ഉം Fixed!",
        subtitle: "Pending orders ഒന്നുമില്ല",
        color: Colors.green,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _pendingFix.length,
      itemBuilder: (context, index) {
        final order = _pendingFix[index];
        final docId = order['_docId'] ?? '';
        final isProcessing = _processingIds.contains(docId);
        return _pendingOrderCard(order, isProcessing);
      },
    );
  }

  Widget _pendingOrderCard(Map<String, dynamic> order, bool isProcessing) {
    final docId = order['_docId'] ?? '';
    final customerName = order['CUSTOMER_NAME'] ?? 'Unknown';
    final route = order['ASSIGNED_ROUTE'] ?? '-';
    final regionId = order['REGION_ID'] ?? '-';
    final status = order['PHONE_ORDER_STATUS'] ?? '-';
    final addedBy = order['ADDED_BY_NAME'] ?? '-';
    final grandTotal = order['GRAND_TOTAL']?.toString() ?? '0';
    final addedDate = _formatTimestamp(order['ADDED_DATE']);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isProcessing
                ? Colors.blue.shade300
                : Colors.orange.shade200,
            width: 1.5,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header Row ──────────────────────────────────
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.phone_in_talk,
                        color: Colors.orange.shade700, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          customerName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          "Added by: $addedBy",
                          style: TextStyle(
                              color: Colors.grey.shade600, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  // Processing spinner OR warning icon
                  if (isProcessing)
                    const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "FIXING...",
                        style: TextStyle(
                          color: Colors.orange.shade800,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const Divider(height: 16),
              // ── Info Grid ──────────────────────────────────
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _infoChip(Icons.route, "Route: $route", Colors.blue),
                  _infoChip(Icons.map, "Region: $regionId", Colors.purple),
                  _infoChip(Icons.circle, status, Colors.orange),
                  _infoChip(Icons.currency_rupee,
                      "Total: AED $grandTotal", Colors.green),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.access_time, size: 13, color: Colors.grey.shade500),
                  const SizedBox(width: 4),
                  Text(
                    addedDate,
                    style:
                    TextStyle(color: Colors.grey.shade500, fontSize: 11),
                  ),
                  const Spacer(),
                  // Manual retry button
                  if (!isProcessing)
                    TextButton.icon(
                      onPressed: () {
                        if (!_processingIds.contains(docId)) {
                          _fixOrderById(docId, order);
                        }
                      },
                      icon: const Icon(Icons.refresh, size: 14),
                      label: const Text("Retry", style: TextStyle(fontSize: 12)),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  LIST 2 – FIXED ORDERS
  // ══════════════════════════════════════════════════════════════

  Widget _buildFixedList() {
    if (_fixedOrders.isEmpty) {
      return _emptyState(
        icon: Icons.hourglass_empty,
        title: "ഇതുവരെ Fix ചെയ്തിട്ടില്ല",
        subtitle: "Fixed orders ഇവിടെ കാണും",
        color: Colors.blue,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _fixedOrders.length,
      itemBuilder: (context, index) {
        final order = _fixedOrders[index];
        return _fixedOrderCard(order);
      },
    );
  }

  Widget _fixedOrderCard(Map<String, dynamic> order) {
    final customerName = order['CUSTOMER_NAME'] ?? 'Unknown';
    final route = order['ASSIGNED_ROUTE'] ?? '-';
    final regionId = order['REGION_ID'] ?? '-';
    final status = order['PHONE_ORDER_STATUS'] ?? '-';
    final staffId = order['_fixedStaffId'] ?? '-';
    final staffName = order['_fixedStaffName'] ?? '-';
    final addedBy = order['ADDED_BY_NAME'] ?? '-';
    final grandTotal = order['GRAND_TOTAL']?.toString() ?? '0';
    final addedDate = _formatTimestamp(order['ADDED_DATE']);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.green.shade200, width: 1.5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header Row ──────────────────────────────────
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.check_circle,
                        color: Colors.green.shade700, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          customerName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          "Added by: $addedBy",
                          style: TextStyle(
                              color: Colors.grey.shade600, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "FIXED ✓",
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 16),
              // ── Fixed Info ─────────────────────────────────
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(Icons.person_pin,
                        color: Colors.green.shade700, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "ORDER_BY_ID Updated",
                            style: TextStyle(
                              color: Colors.green.shade700,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "$staffName  ($staffId)",
                            style: TextStyle(
                              color: Colors.green.shade900,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // ── Info Chips ─────────────────────────────────
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _infoChip(Icons.route, "Route: $route", Colors.blue),
                  _infoChip(Icons.map, "Region: $regionId", Colors.purple),
                  _infoChip(Icons.circle, status, Colors.teal),
                  _infoChip(Icons.currency_rupee,
                      "Total: AED $grandTotal", Colors.green),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.access_time,
                      size: 13, color: Colors.grey.shade500),
                  const SizedBox(width: 4),
                  Text(
                    addedDate,
                    style: TextStyle(
                        color: Colors.grey.shade500, fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  HELPER WIDGETS
  // ══════════════════════════════════════════════════════════════

  Widget _infoChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
                color: color, fontSize: 11, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _emptyState({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: color.withOpacity(0.4)),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════
  //  UTILS
  // ══════════════════════════════════════════════════════════════

  String _formatTimestamp(dynamic ts) {
    if (ts == null) return '-';
    if (ts is Timestamp) {
      final dt = ts.toDate().toLocal();
      return "${dt.day.toString().padLeft(2, '0')}/"
          "${dt.month.toString().padLeft(2, '0')}/"
          "${dt.year}  "
          "${dt.hour.toString().padLeft(2, '0')}:"
          "${dt.minute.toString().padLeft(2, '0')}";
    }
    return ts.toString();
  }
}