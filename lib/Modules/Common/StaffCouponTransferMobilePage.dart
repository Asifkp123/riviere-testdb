import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../Cashier(Web)/models/staff.dart';
import '../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addProductScreen_AddEnquirySE.dart';

class StaffCouponTransferMobilePage extends StatefulWidget {
  final String senderId;
  final String senderName;
  final String senderRole;
  final String? senderRegionId;
  final String? senderRegionName;

  const StaffCouponTransferMobilePage({
    super.key,
    required this.senderId,
    required this.senderName,
    required this.senderRole,
    this.senderRegionId,
    this.senderRegionName,
  });

  @override
  State<StaffCouponTransferMobilePage> createState() =>
      _StaffCouponTransferMobilePageState();
}

class _StaffCouponTransferMobilePageState
    extends State<StaffCouponTransferMobilePage> {
  final TextEditingController _barcodeInputController = TextEditingController();
  final TextEditingController _recipientSearchController =
      TextEditingController();

  String? _effectiveRegionId;
  String? _effectiveRegionName;

  bool _isLoadingStaff = true;
  bool _isProcessingBarcode = false;
  bool _isSubmitting = false;
  bool _showCamera = false;

  List<StaffModel> _availableStaffList = [];
  StaffModel? _selectedRecipient;

  // Staged coupon books for transfer
  final List<Map<String, dynamic>> _stagedBooks = [];

  @override
  void initState() {
    super.initState();
    _effectiveRegionId = widget.senderRegionId;
    _effectiveRegionName = widget.senderRegionName;
    _initializeData();
  }

  @override
  void dispose() {
    _barcodeInputController.dispose();
    _recipientSearchController.dispose();
    super.dispose();
  }

  Future<void> _initializeData() async {
    try {
      if (_effectiveRegionId == null || _effectiveRegionId!.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        _effectiveRegionId = prefs.getString('regionId') ??
            prefs.getString('staffRegionId') ??
            prefs.getString('userRegionId');
        _effectiveRegionName = prefs.getString('region') ??
            prefs.getString('staffRegion') ??
            prefs.getString('userRegion');
      }

      if (_effectiveRegionId == null || _effectiveRegionId!.isEmpty) {
        // Query current staff profile
        final doc = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .doc(widget.senderId)
            .get();
        if (doc.exists) {
          final data = doc.data()!;
          _effectiveRegionId = (data['STAFF_REGION_ID'] ?? '').toString();
          _effectiveRegionName = (data['STAFF_REGION'] ?? '').toString();
        }
      }

      await _fetchActiveColleagues();
    } catch (e) {
      debugPrint("Error initializing transfer page: $e");
    } finally {
      if (mounted) {
        setState(() => _isLoadingStaff = false);
      }
    }
  }

  Future<void> _fetchActiveColleagues() async {
    try {
      Query query = FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STATUS', isEqualTo: 'ACTIVE');

      if (_effectiveRegionId != null && _effectiveRegionId!.isNotEmpty) {
        query = query.where('STAFF_REGION_ID', isEqualTo: _effectiveRegionId);
      }

      final snapshot = await query.get();
      final List<StaffModel> list = [];

      for (var doc in snapshot.docs) {
        if (doc.id == widget.senderId) continue; // Exclude self
        final data = doc.data() as Map<String, dynamic>;
        list.add(StaffModel.fromJson(data));
      }

      // Sort by Name
      list.sort((a, b) => a.staffName.toLowerCase().compareTo(b.staffName.toLowerCase()));

      if (mounted) {
        setState(() {
          _availableStaffList = list;
        });
      }
    } catch (e) {
      debugPrint("Error fetching colleagues: $e");
    }
  }

  Future<void> _verifyAndAddBook(String rawCode) async {
    final cleanCode = rawCode.trim().toUpperCase();
    if (cleanCode.isEmpty) return;

    if (_isProcessingBarcode) return;

    // Check duplicate in staged list
    if (_stagedBooks.any((b) => b['bookId'] == cleanCode)) {
      _showWarningSnackBar("Book $cleanCode is already in your transfer list!");
      _barcodeInputController.clear();
      return;
    }

    setState(() => _isProcessingBarcode = true);

    try {
      final doc = await FirebaseFirestore.instance
          .collection('COUPONBOOKS')
          .doc(cleanCode)
          .get();

      if (!doc.exists) {
        _showErrorSnackBar("Book $cleanCode not found in COUPONBOOKS inventory!");
        return;
      }

      final data = doc.data()!;

      // 1. Check if already sold
      final isSold = (data['salesStatus'] == true) || (data['status'] == 'SOLD');
      if (isSold) {
        _showErrorSnackBar("Book $cleanCode has already been sold to a customer!");
        return;
      }

      // 2. Strict Ownership Check: Must be held by THIS sender
      final currentHolderId = (data['currentHolderId'] ?? '').toString();
      if (currentHolderId.isNotEmpty && currentHolderId != widget.senderId) {
        final holderName = data['currentHolderName'] ?? 'another staff';
        _showErrorSnackBar(
          "Book $cleanCode is currently held by $holderName! You can only transfer books in your own stock.",
        );
        return;
      }

      // Valid book held by sender
      final String seriesName = (data['seriesName'] ?? '').toString();
      final String couponName = (data['couponName'] ?? 'Coupon Book').toString();
      final String couponId = (data['couponId'] ?? '').toString();
      final int totalLeafCount = (data['totalLeafCount'] ?? 11) as int;
      final double couponBookPrice =
          (data['couponBookPrice'] ?? 0.0).toDouble();

      setState(() {
        _stagedBooks.insert(0, {
          'bookId': cleanCode,
          'seriesName': seriesName,
          'couponName': couponName,
          'couponId': couponId,
          'totalLeafCount': totalLeafCount,
          'couponBookPrice': couponBookPrice,
          'data': data,
        });
        _barcodeInputController.clear();
      });

      _showSuccessSnackBar("Book $cleanCode verified & added!");
    } catch (e) {
      _showErrorSnackBar("Verification error: ${e.toString()}");
    } finally {
      if (mounted) {
        setState(() => _isProcessingBarcode = false);
      }
    }
  }

  void _removeBook(int index) {
    setState(() {
      _stagedBooks.removeAt(index);
    });
  }

  Future<void> _submitTransfer() async {
    if (_selectedRecipient == null) {
      _showWarningSnackBar("Please select a recipient staff member first.");
      return;
    }

    if (_stagedBooks.isEmpty) {
      _showWarningSnackBar("Please scan or enter at least one coupon book.");
      return;
    }

    final recipient = _selectedRecipient!;
    final totalCount = _stagedBooks.length;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.swap_horiz_rounded, color: blue3F9D, size: 24),
            SizedBox(width: 8),
            Text('Confirm Transfer', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Transfer $totalCount coupon book(s) to:',
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.person, color: blue3F9D, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recipient.staffName,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        Text(
                          '${recipient.staffJobRole} • ${recipient.staffPhoneNumber}',
                          style: const TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'The recipient will see this transfer in their Pending tab to approve or reject.',
              style: TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: blue3F9D,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Confirm & Send', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isSubmitting = true);

    try {
      final transferId = DateTime.now().millisecondsSinceEpoch.toString();
      final now = DateTime.now().toUtc();
      final uaeTime = DateTime(
        now.year,
        now.month,
        now.day,
        now.hour + 4,
        now.minute,
        now.second,
      );
      final ts = Timestamp.fromMillisecondsSinceEpoch(uaeTime.millisecondsSinceEpoch);
      final uaeDate = ts.toDate();

      final String addedDate = "${uaeDate.year}-"
          "${uaeDate.month.toString().padLeft(2, '0')}-"
          "${uaeDate.day.toString().padLeft(2, '0')} "
          "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";

      // Group staged books by couponId
      final Map<String, Map<String, dynamic>> summaryMap = {};
      final List<String> bookIds = [];

      for (var b in _stagedBooks) {
        final bId = b['bookId'] as String;
        bookIds.add(bId);

        final cid = (b['couponId'] ?? '').toString();
        if (!summaryMap.containsKey(cid)) {
          summaryMap[cid] = {
            'couponId': cid,
            'couponName': b['couponName'] ?? 'Coupon Book',
            'quantity': 0,
            'serialNumber': b['seriesName'] ?? '',
            'TYPE': 'LOADING',
          };
        }
        summaryMap[cid]!['quantity'] =
            (summaryMap[cid]!['quantity'] as int) + 1;
      }

      final couponsSummary = summaryMap.values.toList();

      final batch = FirebaseFirestore.instance.batch();

      // 1. Update COUPONBOOKS documents and subcollection history
      for (var b in _stagedBooks) {
        final bId = b['bookId'] as String;
        final bookRef =
            FirebaseFirestore.instance.collection('COUPONBOOKS').doc(bId);

        batch.update(bookRef, {
          'currentHolderId': recipient.staffId,
          'currentHolderName': recipient.staffName,
          'currentHolderRole': recipient.staffJobRole,
          'currentHolderType': recipient.staffJobRole.toUpperCase(),
          'status': 'WITH_STAFF',
          'lastTransferredAt': FieldValue.serverTimestamp(),
        });

        final historyRef = bookRef.collection('history').doc(transferId);
        batch.set(historyRef, {
          'transferId': transferId,
          'fromHolderId': widget.senderId,
          'fromHolderName': widget.senderName,
          'fromHolderRole': widget.senderRole,
          'toHolderId': recipient.staffId,
          'toHolderName': recipient.staffName,
          'toHolderRole': recipient.staffJobRole,
          'timestamp': FieldValue.serverTimestamp(),
          'transferType': 'STAFF_TO_STAFF',
        });
      }

      // 2. COUPON_BOOK_TRANSFERS document
      final cbtRef = FirebaseFirestore.instance
          .collection('COUPON_BOOK_TRANSFERS')
          .doc(transferId);
      batch.set(cbtRef, {
        'id': transferId,
        'fromHolderId': widget.senderId,
        'fromHolderName': widget.senderName,
        'fromHolderRole': widget.senderRole,
        'toHolderId': recipient.staffId,
        'toHolderName': recipient.staffName,
        'toHolderRole': recipient.staffJobRole,
        'bookIds': bookIds,
        'totalBooks': totalCount,
        'transferDate': FieldValue.serverTimestamp(),
        'transferType': 'STAFF_TO_STAFF',
        'status': 'Pending',
        'regionId': _effectiveRegionId ?? '',
        'regionName': _effectiveRegionName ?? '',
      });

      // 3. STOCK_TRANSFER document
      final stockTransferData = {
        'ID': transferId,
        'TRANSFER_TYPE': 'COUPON_TRANSFER',
        'TRANSFER_STATUS': 'Pending',
        'ADDED_BY': widget.senderId,
        'ADDED_BY_NAME': widget.senderName,
        'ADDED_BY_TYPE': widget.senderRole,
        'ADDED_DATE': addedDate,
        'ADDED_DATE_MILLIS': ts.millisecondsSinceEpoch,
        'APPROVED_BY': '',
        'APPROVED_DATE': '',
        'REGION_ID': _effectiveRegionId ?? '',
        'REGION_NAME': _effectiveRegionName ?? '',
        'TRANSFER_TO_STAFF_ID': recipient.staffId,
        'TRANSFER_TO_STAFF_NAME': recipient.staffName,
        'TRANSFER_TO_STAFF_TYPE': recipient.staffJobRole,
        'TRANSFER_TO_STAFF_ROUTE': recipient.staffRoute,
        'TRANSFER_TO_STAFF_ROUTE_ID': recipient.staffRouteId,
        'COUPONS': couponsSummary,
        'TYPE': 'LOADING',
      };

      final stRef = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .doc(transferId);
      batch.set(stRef, stockTransferData);

      final senderStRef = FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(widget.senderId)
          .collection('STOCK_TRANSFER')
          .doc(transferId);
      batch.set(senderStRef, stockTransferData);

      final recipientStRef = FirebaseFirestore.instance
          .collection('STOCKS')
          .doc(recipient.staffId)
          .collection('STOCK_TRANSFER')
          .doc(transferId);
      batch.set(recipientStRef, stockTransferData);

      await batch.commit();

      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: const Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 28),
                SizedBox(width: 8),
                Text('Transfer Submitted'),
              ],
            ),
            content: Text(
              '$totalCount coupon book(s) have been successfully transferred to ${recipient.staffName}. The transfer is pending their approval.',
              style: const TextStyle(fontSize: 14),
            ),
            actions: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue3F9D,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  Navigator.pop(ctx); // Close dialog
                  Navigator.pop(context); // Go back from transfer page
                },
                child: const Text('Done', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      _showErrorSnackBar("Transfer failed: ${e.toString()}");
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  void _showErrorSnackBar(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }

  void _showWarningSnackBar(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.orange.shade800),
    );
  }

  void _showSuccessSnackBar(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.green.shade700,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: const Appbar_Widget(
        title: "Coupon Transfer",
        height: 66,
      ),
      body: _isLoadingStaff
          ? const Center(child: CircularProgressIndicator(color: blue3F9D))
          : Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. Sender Info Badge
                        _buildSenderInfoCard(),
                        const SizedBox(height: 16),

                        // 2. Recipient Selector
                        _buildRecipientSelectorCard(),
                        const SizedBox(height: 16),

                        // 3. Scan & Input Card
                        _buildScanAndInputCard(),
                        const SizedBox(height: 16),

                        // 4. Staged Books Card
                        _buildStagedBooksCard(),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),

                // Bottom Submit Bar
                _buildBottomSubmitBar(),
              ],
            ),
    );
  }

  Widget _buildSenderInfoCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: blue3F9D,
            child: const Icon(Icons.person, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.senderName,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Text(
                  'Sender: ${widget.senderRole} ${_effectiveRegionName != null && _effectiveRegionName!.isNotEmpty ? "• $_effectiveRegionName" : ""}',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.blue.shade300),
            ),
            child: const Text(
              'TRANSFER OUT',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: blue3F9D),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipientSelectorCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.person_add_alt_1, size: 18, color: blue3F9D),
              SizedBox(width: 8),
              Text(
                'Transfer To (Recipient Staff)',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (_selectedRecipient != null) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFF86EFAC)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedRecipient!.staffName,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        Text(
                          '${_selectedRecipient!.staffJobRole} • ${_selectedRecipient!.staffPhoneNumber}',
                          style: const TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                    ),
                    onPressed: () {
                      setState(() => _selectedRecipient = null);
                    },
                    icon: const Icon(Icons.close, size: 16, color: Colors.red),
                    label: const Text('Change', style: TextStyle(fontSize: 12, color: Colors.red)),
                  ),
                ],
              ),
            ),
          ] else ...[
            Autocomplete<StaffModel>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                final query = textEditingValue.text.trim().toLowerCase();
                if (query.isEmpty) {
                  return _availableStaffList;
                }
                return _availableStaffList.where((staff) {
                  final nameMatch = staff.staffName.toLowerCase().contains(query);
                  final phoneMatch = staff.staffPhoneNumber.contains(query);
                  final roleMatch = staff.staffJobRole.toLowerCase().contains(query);
                  return nameMatch || phoneMatch || roleMatch;
                });
              },
              displayStringForOption: (StaffModel staff) =>
                  '${staff.staffName} (${staff.staffJobRole})',
              onSelected: (StaffModel staff) {
                setState(() => _selectedRecipient = staff);
              },
              fieldViewBuilder:
                  (context, controller, focusNode, onEditingComplete) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: InputDecoration(
                    hintText: 'Search staff by name, role or phone...',
                    hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
                    prefixIcon: const Icon(Icons.search, size: 20, color: blue3F9D),
                    filled: true,
                    fillColor: const Color(0xFFF8FAFC),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: blue3F9D, width: 1.5),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  ),
                );
              },
              optionsViewBuilder: (context, onSelected, options) {
                return Align(
                  alignment: Alignment.topLeft,
                  child: Material(
                    elevation: 4,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: MediaQuery.of(context).size.width - 64,
                      constraints: const BoxConstraints(maxHeight: 250),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        itemCount: options.length,
                        separatorBuilder: (_, __) =>
                            const Divider(height: 1, color: Color(0xFFF1F5F9)),
                        itemBuilder: (context, idx) {
                          final staff = options.elementAt(idx);
                          return ListTile(
                            dense: true,
                            leading: CircleAvatar(
                              radius: 14,
                              backgroundColor: blue3F9D.withOpacity(0.1),
                              child: Text(
                                staff.staffName.isNotEmpty ? staff.staffName[0].toUpperCase() : 'S',
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: blue3F9D),
                              ),
                            ),
                            title: Text(
                              staff.staffName,
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                            ),
                            subtitle: Text(
                              '${staff.staffJobRole} • ${staff.staffPhoneNumber}',
                              style: const TextStyle(fontSize: 11, color: Colors.black54),
                            ),
                            onTap: () => onSelected(staff),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildScanAndInputCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.qr_code_scanner, size: 18, color: blue3F9D),
                  SizedBox(width: 8),
                  Text(
                    'Scan / Type Coupon Barcode',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                  ),
                ],
              ),
              IconButton(
                icon: Icon(
                  _showCamera ? Icons.keyboard_alt_outlined : Icons.camera_alt_outlined,
                  color: blue3F9D,
                  size: 22,
                ),
                tooltip: _showCamera ? 'Switch to Typing' : 'Open Camera Scanner',
                onPressed: () {
                  setState(() => _showCamera = !_showCamera);
                },
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Camera Scanner Box (if toggled)
          if (_showCamera) ...[
            Container(
              height: 200,
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: blue3F9D.withOpacity(0.3)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(11),
                child: QRScannerWidget(
                  onQRScanned: (scannedData) {
                    if (!_isProcessingBarcode) {
                      _barcodeInputController.text = scannedData;
                      _verifyAndAddBook(scannedData);
                    }
                  },
                ),
              ),
            ),
          ],

          // Barcode Text Field
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _barcodeInputController,
                  textCapitalization: TextCapitalization.characters,
                  enabled: !_isProcessingBarcode,
                  decoration: InputDecoration(
                    hintText: 'e.g. AA34503 or scan barcode',
                    hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
                    prefixIcon: const Icon(Icons.bookmark_border, size: 18, color: blue3F9D),
                    filled: true,
                    fillColor: const Color(0xFFF8FAFC),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: blue3F9D, width: 1.5),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  ),
                  onSubmitted: (val) => _verifyAndAddBook(val),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _isProcessingBarcode
                    ? null
                    : () => _verifyAndAddBook(_barcodeInputController.text),
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue3F9D,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: _isProcessingBarcode
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Row(
                        children: [
                          Icon(Icons.add, size: 16, color: Colors.white),
                          SizedBox(width: 4),
                          Text('Add', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'System strictly verifies that the scanned book belongs to your current in-hand stock.',
            style: TextStyle(fontSize: 11, color: Colors.black45),
          ),
        ],
      ),
    );
  }

  Widget _buildStagedBooksCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.format_list_bulleted, size: 18, color: blue3F9D),
                  const SizedBox(width: 8),
                  Text(
                    'Books to Transfer (${_stagedBooks.length})',
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                  ),
                ],
              ),
              if (_stagedBooks.isNotEmpty)
                TextButton(
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    minimumSize: Size.zero,
                  ),
                  onPressed: () => setState(() => _stagedBooks.clear()),
                  child: const Text('Clear All', style: TextStyle(fontSize: 11, color: Colors.red)),
                ),
            ],
          ),
          const Divider(height: 16),
          if (_stagedBooks.isEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.qr_code_2, size: 40, color: Colors.grey.shade300),
                    const SizedBox(height: 8),
                    const Text(
                      'No coupon books scanned yet',
                      style: TextStyle(fontSize: 12, color: Colors.black45),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Scan or type a barcode above to add to this transfer',
                      style: TextStyle(fontSize: 11, color: Colors.black38),
                    ),
                  ],
                ),
              ),
            ),
          ] else ...[
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _stagedBooks.length,
              separatorBuilder: (_, __) => const Divider(height: 8, color: Color(0xFFF1F5F9)),
              itemBuilder: (context, idx) {
                final item = _stagedBooks[idx];
                return Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: blue3F9D.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '#${idx + 1}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: blue3F9D,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['bookId'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              letterSpacing: 0.5,
                            ),
                          ),
                          Text(
                            '${item['couponName']} • Series: ${item['seriesName']}',
                            style: const TextStyle(fontSize: 11, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
                      onPressed: () => _removeBook(idx),
                    ),
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBottomSubmitBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(top: BorderSide(color: Color(0xFFE2E8F0))),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            onPressed: (_isSubmitting || _stagedBooks.isEmpty || _selectedRecipient == null)
                ? null
                : _submitTransfer,
            style: ElevatedButton.styleFrom(
              backgroundColor: blue3F9D,
              disabledBackgroundColor: Colors.grey.shade300,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            icon: _isSubmitting
                ? const SizedBox.shrink()
                : const Icon(Icons.send_rounded, color: Colors.white, size: 18),
            label: _isSubmitting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : Text(
                    _stagedBooks.isNotEmpty
                        ? 'TRANSFER ${_stagedBooks.length} BOOK(S)'
                        : 'SUBMIT TRANSFER',
                    style: TextStyle(
                      color: (_stagedBooks.isEmpty || _selectedRecipient == null)
                          ? Colors.grey.shade500
                          : Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
