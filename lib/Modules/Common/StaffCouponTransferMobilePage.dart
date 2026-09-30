import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Constants/myColors.dart';
import 'web_coupon_camera_scanner_dialog.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../Cashier(Web)/models/staff.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import '../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addProductScreen_AddEnquirySE.dart';

class StaffCouponTransferMobilePage extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final driverPro = Provider.of<DriverProvider>(context);

    // Auto-initialize transfer state if not already initialized for this sender
    if (!driverPro.isTransferInitialized ||
        driverPro.currentTransferSenderId != senderId) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        driverPro.initStaffCouponTransfer(
          senderId: senderId,
          senderRegionId: senderRegionId,
          senderRegionName: senderRegionName,
        );
      });
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: const Appbar_Widget(
        title: "Coupon Transfer",
        height: 66,
      ),
      body: driverPro.isTransferLoadingStaff
          ? const Center(child: CircularProgressIndicator(color: blue3F9D))
          : Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. Sender Info Card
                        _buildSenderInfoCard(driverPro),
                        const SizedBox(height: 16),

                        // 2. Recipient Selector Card
                        _buildRecipientSelectorCard(context, driverPro),
                        const SizedBox(height: 16),

                        // 3. Scan & Input Card
                        _buildScanAndInputCard(context, driverPro),
                        const SizedBox(height: 16),

                        // 4. Staged Books Card
                        _buildStagedBooksCard(driverPro),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),

                // 5. Bottom Submit Bar
                _buildBottomSubmitBar(context, driverPro),
              ],
            ),
    );
  }

  Widget _buildSenderInfoCard(DriverProvider driverPro) {
    final regionLabel = driverPro.transferEffectiveRegionName ?? '';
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
                  senderName,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Text(
                  'Sender: $senderRole${regionLabel.isNotEmpty ? " • $regionLabel" : ""}',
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
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: blue3F9D,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipientSelectorCard(
    BuildContext context,
    DriverProvider driverPro,
  ) {
    final selectedRecipient = driverPro.transferSelectedRecipient;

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
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (selectedRecipient != null) ...[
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
                          selectedRecipient.staffName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          '${selectedRecipient.staffJobRole} • ${selectedRecipient.staffPhoneNumber}',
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
                    onPressed: () => driverPro.selectTransferRecipient(null),
                    icon: const Icon(Icons.close, size: 16, color: Colors.red),
                    label: const Text(
                      'Change',
                      style: TextStyle(fontSize: 12, color: Colors.red),
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            TextField(
              controller: driverPro.transferRecipientSearchController,
              onChanged: (val) => driverPro.setTransferStaffSearchQuery(val.trim()),
              decoration: InputDecoration(
                hintText: 'Search staff by name, role or phone...',
                hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
                prefixIcon: const Icon(Icons.search, size: 20, color: blue3F9D),
                suffixIcon: driverPro.transferRecipientSearchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
                        onPressed: () => driverPro.clearTransferRecipientSearch(),
                      )
                    : null,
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
            ),
            if (driverPro.isTransferLoadingStaff) ...[
              const SizedBox(height: 10),
              const Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2, color: blue3F9D),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Loading staff members...',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ] else ...[
              Builder(
                builder: (context) {
                  final query = driverPro.transferStaffSearchQuery.toLowerCase();
                  if (query.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  final filteredStaff = driverPro.transferAvailableStaffList.where((staff) {
                    final nameMatch = staff.staffName.toLowerCase().contains(query);
                    final phoneMatch = staff.staffPhoneNumber.contains(query);
                    final roleMatch = staff.staffJobRole.toLowerCase().contains(query);
                    final regionMatch = staff.staffRegion.toLowerCase().contains(query);
                    return nameMatch || phoneMatch || roleMatch || regionMatch;
                  }).toList();

                  if (filteredStaff.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Center(
                          child: Text(
                            'No staff found matching "${driverPro.transferStaffSearchQuery}"',
                            style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                          ),
                        ),
                      ),
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Container(
                      constraints: const BoxConstraints(maxHeight: 220),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        itemCount: filteredStaff.length,
                        separatorBuilder: (_, __) =>
                            const Divider(height: 1, color: Color(0xFFF1F5F9)),
                        itemBuilder: (context, idx) {
                          final staff = filteredStaff[idx];
                          return ListTile(
                            dense: true,
                            leading: CircleAvatar(
                              radius: 15,
                              backgroundColor: blue3F9D.withOpacity(0.1),
                              child: Text(
                                staff.staffName.isNotEmpty
                                    ? staff.staffName[0].toUpperCase()
                                    : 'S',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: blue3F9D,
                                ),
                              ),
                            ),
                            title: Text(
                              staff.staffName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            subtitle: Text(
                              '${staff.staffJobRole}${staff.staffRegion.isNotEmpty ? " • ${staff.staffRegion}" : ""} • ${staff.staffPhoneNumber}',
                              style: const TextStyle(fontSize: 11, color: Colors.black54),
                            ),
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: blue3F9D.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'Select',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: blue3F9D,
                                ),
                              ),
                            ),
                            onTap: () => driverPro.selectTransferRecipient(staff),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildScanAndInputCard(
    BuildContext context,
    DriverProvider driverPro,
  ) {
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
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
              IconButton(
                icon: Icon(
                  driverPro.transferShowCamera
                      ? Icons.keyboard_alt_outlined
                      : Icons.camera_alt_outlined,
                  color: blue3F9D,
                  size: 22,
                ),
                tooltip: driverPro.transferShowCamera
                    ? 'Switch to Typing'
                    : 'Open Camera Scanner',
                onPressed: () async {
                  if (kIsWeb) {
                    final scanned = await WebCouponCameraScannerDialog.scanSingle(
                      context,
                      title: 'Scan Coupon Barcode',
                      keepSeries: true,
                    );
                    if (scanned != null && scanned.isNotEmpty && context.mounted) {
                      driverPro.transferBarcodeInputController.text = scanned;
                      driverPro.verifyAndAddTransferBook(
                        rawCode: scanned,
                        senderId: senderId,
                        onError: (msg) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(msg), backgroundColor: Colors.red),
                          );
                        },
                        onSuccess: (msg) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(msg),
                              backgroundColor: Colors.green.shade700,
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                      );
                    }
                  } else {
                    driverPro.toggleTransferShowCamera();
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Camera Scanner Box (if toggled on mobile)
          if (!kIsWeb && driverPro.transferShowCamera) ...[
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
                    if (!driverPro.isTransferProcessingBarcode) {
                      driverPro.transferBarcodeInputController.text = scannedData;
                      driverPro.verifyAndAddTransferBook(
                        rawCode: scannedData,
                        senderId: senderId,
                        onError: (msg) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(msg), backgroundColor: Colors.red),
                          );
                        },
                        onSuccess: (msg) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(msg),
                              backgroundColor: Colors.green.shade700,
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                      );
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
                  controller: driverPro.transferBarcodeInputController,
                  textCapitalization: TextCapitalization.characters,
                  enabled: !driverPro.isTransferProcessingBarcode,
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
                  onSubmitted: (val) {
                    driverPro.verifyAndAddTransferBook(
                      rawCode: val,
                      senderId: senderId,
                      onError: (msg) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(msg), backgroundColor: Colors.red),
                        );
                      },
                      onSuccess: (msg) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(msg),
                            backgroundColor: Colors.green.shade700,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: driverPro.isTransferProcessingBarcode
                    ? null
                    : () {
                        driverPro.verifyAndAddTransferBook(
                          rawCode: driverPro.transferBarcodeInputController.text,
                          senderId: senderId,
                          onError: (msg) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(msg), backgroundColor: Colors.red),
                            );
                          },
                          onSuccess: (msg) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(msg),
                                backgroundColor: Colors.green.shade700,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue3F9D,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: driverPro.isTransferProcessingBarcode
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Row(
                        children: [
                          Icon(Icons.add, size: 16, color: Colors.white),
                          SizedBox(width: 4),
                          Text(
                            'Add',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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

  Widget _buildStagedBooksCard(DriverProvider driverPro) {
    final stagedBooks = driverPro.transferStagedBooks;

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
                    'Books to Transfer (${stagedBooks.length})',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
              if (stagedBooks.isNotEmpty)
                TextButton(
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    minimumSize: Size.zero,
                  ),
                  onPressed: () => driverPro.clearAllTransferStagedBooks(),
                  child: const Text('Clear All', style: TextStyle(fontSize: 11, color: Colors.red)),
                ),
            ],
          ),
          const Divider(height: 16),
          if (stagedBooks.isEmpty) ...[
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
              itemCount: stagedBooks.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 8, color: Color(0xFFF1F5F9)),
              itemBuilder: (context, idx) {
                final item = stagedBooks[idx];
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
                            item['bookId'] ?? '',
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
                      onPressed: () => driverPro.removeTransferStagedBook(idx),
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

  Widget _buildBottomSubmitBar(
    BuildContext context,
    DriverProvider driverPro,
  ) {
    final canSubmit = !driverPro.isTransferSubmitting &&
        driverPro.transferStagedBooks.isNotEmpty &&
        driverPro.transferSelectedRecipient != null;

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
            onPressed: canSubmit
                ? () async {
                    final recipient = driverPro.transferSelectedRecipient!;
                    final count = driverPro.transferStagedBooks.length;

                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        title: const Row(
                          children: [
                            Icon(Icons.swap_horiz_rounded, color: blue3F9D, size: 24),
                            SizedBox(width: 8),
                            Text(
                              'Confirm Transfer',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ],
                        ),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Transfer $count coupon book(s) to:',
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
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Text(
                                          '${recipient.staffJobRole} • ${recipient.staffPhoneNumber}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.black54,
                                          ),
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
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text('Confirm & Send', style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    );

                    if (confirmed != true) return;

                    driverPro.submitStaffCouponTransfer(
                      senderId: senderId,
                      senderName: senderName,
                      senderRole: senderRole,
                      onError: (msg) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(msg), backgroundColor: Colors.red),
                        );
                      },
                      onSuccess: () {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (ctx) => AlertDialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            title: const Row(
                              children: [
                                Icon(Icons.check_circle, color: Colors.green, size: 28),
                                SizedBox(width: 8),
                                Text('Transfer Submitted'),
                              ],
                            ),
                            content: Text(
                              '$count coupon book(s) have been successfully transferred to ${recipient.staffName}. The transfer is pending their approval.',
                              style: const TextStyle(fontSize: 14),
                            ),
                            actions: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: blue3F9D,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.pop(ctx);
                                  Navigator.pop(context);
                                },
                                child: const Text('Done', style: TextStyle(color: Colors.white)),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: blue3F9D,
              disabledBackgroundColor: Colors.grey.shade300,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            icon: driverPro.isTransferSubmitting
                ? const SizedBox.shrink()
                : const Icon(Icons.send_rounded, color: Colors.white, size: 18),
            label: driverPro.isTransferSubmitting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : Text(
                    driverPro.transferStagedBooks.isNotEmpty
                        ? 'TRANSFER ${driverPro.transferStagedBooks.length} BOOK(S)'
                        : 'SUBMIT TRANSFER',
                    style: TextStyle(
                      color: !canSubmit ? Colors.grey.shade500 : Colors.white,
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
