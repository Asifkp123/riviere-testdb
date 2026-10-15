

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/modal/couponModel.dart' hide CouponModel;
import 'package:riviere/Modules/SalesManager/modalClass/coupenModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../store manager (Web)/Controllers/store_manager_web_controller.dart';
import '../../../store manager (Web)/views/Stock Transfer/transfer_storeweb.dart';
import '../../../Common/web_coupon_camera_scanner_dialog.dart';
import 'coupon_transfer_report_screen.dart';

class CouponTransferScreen extends StatefulWidget {
  final String regionId;
  const CouponTransferScreen({super.key, required this.regionId});

  @override
  State<CouponTransferScreen> createState() => _CouponTransferScreenState();
}

class _CouponTransferScreenState extends State<CouponTransferScreen> {
  bool isSerializedTransfer = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
      builder: (ctx, provider, child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: whiteEBEB),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x14000000),
                          blurRadius: 6.0,
                          spreadRadius: 0.0,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Bar
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 38,
                                  width: 38,
                                  decoration: BoxDecoration(
                                    color: blueDBF3.withValues(alpha: 0.4),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.confirmation_number_outlined,
                                    color: blue3F9D,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Coupon Transfer',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: black1111,
                                      ),
                                    ),
                                    Text(
                                      'Transfer serialized coupon books or bulk quantities to cashiers',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: grey5454,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            // Report Button
                            InkWell(
                              onTap: () async {
                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (context) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                                final localPrefs = await SharedPreferences.getInstance();
                                final savedRegionId = localPrefs.getString('staffRegionId');
                                await provider.fetchCoupons(savedRegionId!);
                                provider.reportStartDate = DateTime.now();
                                provider.reportEndDate = DateTime.now();
                                provider.selectedReportCoupon = 'All';
                                await provider.fetchCouponTransferReport(savedRegionId);
                                if (context.mounted) {
                                  Navigator.pop(context);
                                  callNext(
                                    CouponTransferReportScreen(
                                      regionId: savedRegionId,
                                    ),
                                    context,
                                  );
                                }
                              },
                              child: Container(
                                height: 40,
                                padding: const EdgeInsets.symmetric(horizontal: 18),
                                decoration: BoxDecoration(
                                  color: blue2C3F,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.assessment_outlined, color: Colors.white, size: 18),
                                    SizedBox(width: 8),
                                    Text(
                                      'Transfer Report',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),
                        const Divider(color: whiteEBEB, height: 1),
                        const SizedBox(height: 16),

                        // Cashier Selection Section
                        const Text(
                          'Select Cashier',
                          style: TextStyle(
                            fontSize: 14,
                            color: grey5454,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const CashierSelectionWidget(),

                        if (provider.selectedCashier != null) ...[
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: whiteF7F7,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: whiteE6E6),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.account_balance_wallet_outlined, size: 18, color: blue3F9D),
                                    const SizedBox(width: 8),
                                    Text(
                                      "${provider.selectedCashier!.staffName}'s In-Hand Coupons",
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: black1111,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                provider.isFetchingStaffCoupons
                                    ? const Center(
                                        child: Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: CircularProgressIndicator(strokeWidth: 2, color: blue3F9D),
                                        ),
                                      )
                                    : provider.selectedStaffCoupons.isEmpty
                                        ? const Text(
                                            'No coupons currently in hand for this cashier',
                                            style: TextStyle(color: grey5454, fontSize: 13),
                                          )
                                        : Wrap(
                                            spacing: 10,
                                            runSpacing: 8,
                                            children: provider.selectedStaffCoupons.map((coupon) {
                                              return Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(8),
                                                  border: Border.all(color: whiteE6E6),
                                                ),
                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Text(
                                                      coupon['name'] ?? '',
                                                      style: const TextStyle(fontSize: 13, color: black1111, fontWeight: FontWeight.w500),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                      decoration: BoxDecoration(
                                                        color: greenFFBA.withValues(alpha: 0.5),
                                                        borderRadius: BorderRadius.circular(6),
                                                      ),
                                                      child: Text(
                                                        '${coupon['stock'] ?? 0} Books',
                                                        style: const TextStyle(
                                                          fontSize: 12,
                                                          fontWeight: FontWeight.bold,
                                                          color: green7100,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }).toList(),
                                          ),
                              ],
                            ),
                          ),
                        ],

                        const SizedBox(height: 18),

                        // Transfer Mode Selector Tab
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            border: Border.all(color: whiteE6E6),
                            borderRadius: BorderRadius.circular(10.91),
                            color: Colors.white,
                          ),
                          child: Row(
                            children: [
                              // Serialized option: Clicks blocked & UI disabled (ready to re-enable in future)
                              Expanded(
                                child: Opacity(
                                  opacity: 0.45,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                    decoration: BoxDecoration(
                                      color: isSerializedTransfer ? blue3F9D : greyF3F3,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.qr_code_scanner,
                                            size: 18,
                                            color: isSerializedTransfer ? Colors.white : grey5454,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Serialized Transfer (By Book Range)',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: isSerializedTransfer ? Colors.white : grey5454,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          const Icon(
                                            Icons.lock_outline_rounded,
                                            size: 14,
                                            color: grey5454,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              // Bulk Quantity option: Active by default
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    if (isSerializedTransfer) {
                                      setState(() {
                                        isSerializedTransfer = false;
                                      });
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                    decoration: BoxDecoration(
                                      color: !isSerializedTransfer ? blue3F9D : greyF3F3,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.format_list_numbered,
                                            size: 18,
                                            color: !isSerializedTransfer ? Colors.white : grey5454,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Bulk Transfer (By Quantity)',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: !isSerializedTransfer ? Colors.white : grey5454,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),

                        if (isSerializedTransfer) ...[
                          // SERIALIZED TRANSFER CARD
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: whiteEBEB, width: 1.2),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x0A000000),
                                  blurRadius: 8,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: blueDBF3.withValues(alpha: 0.5),
                                      radius: 16,
                                      child: const Icon(Icons.menu_book, color: blue3F9D, size: 18),
                                    ),
                                    const SizedBox(width: 10),
                                    const Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Serialized Book Range Transfer',
                                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: black1111),
                                          ),
                                          Text(
                                            'Select coupon series and define book ranges to issue to cashier',
                                            style: TextStyle(fontSize: 12, color: grey5454),
                                          ),
                                        ],
                                      ),
                                    ),
                                    OutlinedButton.icon(
                                      onPressed: () {
                                        provider.addSerializedTransferEntry();
                                        setState(() {});
                                      },
                                      icon: const Icon(Icons.add, size: 16, color: blue3F9D),
                                      label: const Text(
                                        'Add Series',
                                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: blue3F9D),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        side: const BorderSide(color: blue3F9D),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),

                                Builder(
                                  builder: (context) {
                                    final entries = provider.getSerializedTransferEntries();
                                    int grandTotalBooks = 0;
                                    int totalReadyCount = 0;
                                    for (final e in entries) {
                                      if (e.coupon == null) continue;
                                      for (final r in e.ranges) {
                                        final s = int.tryParse(r.startController.text.trim());
                                        final end = int.tryParse(r.endController.text.trim());
                                        if (s != null && end != null && s > 0 && end >= s) {
                                          grandTotalBooks += (end - s + 1);
                                          totalReadyCount++;
                                        }
                                      }
                                    }

                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ListView.separated(
                                          shrinkWrap: true,
                                          physics: const NeverScrollableScrollPhysics(),
                                          itemCount: entries.length,
                                          separatorBuilder: (context, index) => const SizedBox(height: 16),
                                          itemBuilder: (context, index) {
                                            final entry = entries[index];
                                            final coupon = entry.coupon;

                                            int seriesTotalBooks = 0;
                                            int seriesValidRanges = 0;
                                            for (final r in entry.ranges) {
                                              final s = int.tryParse(r.startController.text.trim());
                                              final end = int.tryParse(r.endController.text.trim());
                                              if (s != null && end != null && s > 0 && end >= s && coupon != null) {
                                                seriesTotalBooks += (end - s + 1);
                                                seriesValidRanges++;
                                              }
                                            }
                                            final hasValidRange = seriesTotalBooks > 0;

                                            final selectedValue = provider.couponTransferList.any((c) => c.couponId == entry.coupon?.couponId)
                                                ? provider.couponTransferList.firstWhere((c) => c.couponId == entry.coupon?.couponId)
                                                : null;

                                            return Container(
                                              padding: const EdgeInsets.all(16),
                                              decoration: BoxDecoration(
                                                color: whiteF7F7,
                                                borderRadius: BorderRadius.circular(12),
                                                border: Border.all(
                                                  color: hasValidRange ? blue3F9D.withValues(alpha: 0.35) : whiteE6E6,
                                                  width: hasValidRange ? 1.5 : 1,
                                                ),
                                              ),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  // Row with Entry Badge and Remove Series Button
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Container(
                                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                            decoration: BoxDecoration(
                                                              color: blue3F9D.withValues(alpha: 0.12),
                                                              borderRadius: BorderRadius.circular(6),
                                                            ),
                                                            child: Text(
                                                              'Coupon Series #${index + 1}',
                                                              style: const TextStyle(
                                                                fontSize: 12,
                                                                fontWeight: FontWeight.bold,
                                                                color: blue3F9D,
                                                              ),
                                                            ),
                                                          ),
                                                          if (hasValidRange) ...[
                                                            const SizedBox(width: 8),
                                                            Container(
                                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                              decoration: BoxDecoration(
                                                                color: Colors.green.withValues(alpha: 0.12),
                                                                borderRadius: BorderRadius.circular(6),
                                                              ),
                                                              child: Text(
                                                                '$seriesTotalBooks Books Ready ($seriesValidRanges ${seriesValidRanges == 1 ? "range" : "ranges"})',
                                                                style: const TextStyle(
                                                                  fontSize: 11,
                                                                  fontWeight: FontWeight.bold,
                                                                  color: Colors.green,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ],
                                                      ),
                                                      if (entries.length > 1)
                                                        InkWell(
                                                          onTap: () {
                                                            provider.removeSerializedTransferEntry(index);
                                                            setState(() {});
                                                          },
                                                          borderRadius: BorderRadius.circular(6),
                                                          child: const Padding(
                                                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                                            child: Row(
                                                              children: [
                                                                Icon(Icons.delete_outline, size: 16, color: Colors.red),
                                                                SizedBox(width: 4),
                                                                Text(
                                                                  'Remove Series',
                                                                  style: TextStyle(
                                                                    fontSize: 12,
                                                                    color: Colors.red,
                                                                    fontWeight: FontWeight.w600,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 12),

                                                  // Select Coupon Series Dropdown
                                                  const Text(
                                                    'Select Coupon Series',
                                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: grey5454),
                                                  ),
                                                  const SizedBox(height: 6),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 14),
                                                    decoration: BoxDecoration(
                                                      color: whiteFFFF,
                                                      borderRadius: BorderRadius.circular(10),
                                                      border: Border.all(color: whiteE6E6),
                                                    ),
                                                    child: DropdownButtonHideUnderline(
                                                      child: DropdownButton<CouponModel>(
                                                        isExpanded: true,
                                                        icon: const Icon(Icons.keyboard_arrow_down, color: grey5454),
                                                        value: selectedValue,
                                                        hint: const Text(
                                                          'Choose a coupon series...',
                                                          style: TextStyle(color: grey5454, fontSize: 13),
                                                        ),
                                                        items: provider.couponTransferList.map((couponItem) {
                                                          final seriesName = (couponItem.serialNumber.trim().isNotEmpty
                                                                  ? couponItem.serialNumber.trim()
                                                                  : couponItem.name.split(' ').first)
                                                              .toUpperCase();
                                                          final leafCount = couponItem.leafCount > 0 ? couponItem.leafCount : 11;
                                                          return DropdownMenuItem<CouponModel>(
                                                            value: couponItem,
                                                            child: Row(
                                                              children: [
                                                                Text(
                                                                  couponItem.name,
                                                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: black1111),
                                                                ),
                                                                const SizedBox(width: 10),
                                                                Container(
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                                  decoration: BoxDecoration(
                                                                    color: blueDBF3.withValues(alpha: 0.5),
                                                                    borderRadius: BorderRadius.circular(6),
                                                                  ),
                                                                  child: Text(
                                                                    'Series: $seriesName',
                                                                    style: const TextStyle(
                                                                      fontSize: 11,
                                                                      fontWeight: FontWeight.bold,
                                                                      color: blue3F9D,
                                                                    ),
                                                                  ),
                                                                ),
                                                                const SizedBox(width: 8),
                                                                Container(
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                                  decoration: BoxDecoration(
                                                                    color: greyF3F3,
                                                                    borderRadius: BorderRadius.circular(6),
                                                                  ),
                                                                  child: Text(
                                                                    '$leafCount Leafs/Book',
                                                                    style: const TextStyle(
                                                                      fontSize: 11,
                                                                      color: grey5454,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        }).toList(),
                                                        onChanged: (val) {
                                                          entry.coupon = val;
                                                          if (index == 0) {
                                                            provider.selectedTransferCoupon = val;
                                                          }
                                                          setState(() {});
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 14),

                                                  // Ranges Section Header
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      const Text(
                                                        'Serial Number Book Ranges',
                                                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: grey5454),
                                                      ),
                                                      Text(
                                                        '${entry.ranges.length} ${entry.ranges.length == 1 ? "range" : "ranges"}',
                                                        style: const TextStyle(fontSize: 12, color: grey8585),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 8),

                                                  // List of Ranges in this Series
                                                  ListView.separated(
                                                    shrinkWrap: true,
                                                    physics: const NeverScrollableScrollPhysics(),
                                                    itemCount: entry.ranges.length,
                                                    separatorBuilder: (context, _) => const SizedBox(height: 10),
                                                    itemBuilder: (context, rIndex) {
                                                      final range = entry.ranges[rIndex];
                                                      final rStart = int.tryParse(range.startController.text.trim());
                                                      final rEnd = int.tryParse(range.endController.text.trim());
                                                      final hasRange = rStart != null && rEnd != null && rStart > 0 && rEnd >= rStart && coupon != null;

                                                      return Container(
                                                        padding: const EdgeInsets.all(12),
                                                        decoration: BoxDecoration(
                                                          color: whiteFFFF,
                                                          borderRadius: BorderRadius.circular(10),
                                                          border: Border.all(
                                                            color: hasRange ? blue3F9D.withValues(alpha: 0.35) : whiteE6E6,
                                                          ),
                                                        ),
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            // Range title & remove button
                                                            Row(
                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    Container(
                                                                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                                                      decoration: BoxDecoration(
                                                                        color: blueDBF3.withValues(alpha: 0.5),
                                                                        borderRadius: BorderRadius.circular(4),
                                                                      ),
                                                                      child: Text(
                                                                        'Range #${rIndex + 1}',
                                                                        style: const TextStyle(
                                                                          fontSize: 11,
                                                                          fontWeight: FontWeight.bold,
                                                                          color: blue3F9D,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    const SizedBox(width: 8),
                                                                    InkWell(
                                                                      onTap: () async {
                                                                        final startScanned =
                                                                            await WebCouponCameraScannerDialog.scanSingle(
                                                                          context,
                                                                          title: '1. Scan START Book',
                                                                          subtitle: coupon != null
                                                                              ? coupon.name
                                                                              : 'Align start coupon barcode in frame',
                                                                          leafCount: coupon?.leafCount ?? 11,
                                                                          keepSeries: false,
                                                                        );
                                                                        if (startScanned == null ||
                                                                            startScanned.isEmpty ||
                                                                            !context.mounted) return;
                                                                        range.startController.text = startScanned;
                                                                        setState(() {});

                                                                        if (!context.mounted) return;
                                                                        final endScanned =
                                                                            await WebCouponCameraScannerDialog.scanSingle(
                                                                          context,
                                                                          title: '2. Scan END Book',
                                                                          subtitle: coupon != null
                                                                              ? coupon.name
                                                                              : 'Align end coupon barcode in frame',
                                                                          leafCount: coupon?.leafCount ?? 11,
                                                                          keepSeries: false,
                                                                        );
                                                                        if (endScanned != null &&
                                                                            endScanned.isNotEmpty &&
                                                                            context.mounted) {
                                                                          range.endController.text = endScanned;
                                                                          setState(() {});
                                                                        }
                                                                      },
                                                                      borderRadius: BorderRadius.circular(4),
                                                                      child: Container(
                                                                        padding: const EdgeInsets.symmetric(
                                                                            horizontal: 6, vertical: 2),
                                                                        decoration: BoxDecoration(
                                                                          color: blue3F9D.withValues(alpha: 0.1),
                                                                          borderRadius: BorderRadius.circular(4),
                                                                          border: Border.all(
                                                                              color: blue3F9D.withValues(alpha: 0.3)),
                                                                        ),
                                                                        child: const Row(
                                                                          mainAxisSize: MainAxisSize.min,
                                                                          children: [
                                                                            Icon(Icons.camera_alt_outlined,
                                                                                size: 12, color: blue3F9D),
                                                                            SizedBox(width: 4),
                                                                            Text(
                                                                              'Scan Camera',
                                                                              style: TextStyle(
                                                                                fontSize: 10,
                                                                                color: blue3F9D,
                                                                                fontWeight: FontWeight.bold,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    if (hasRange) ...[
                                                                      const SizedBox(width: 8),
                                                                      Text(
                                                                        '${rEnd - rStart + 1} Books',
                                                                        style: const TextStyle(
                                                                          fontSize: 11,
                                                                          fontWeight: FontWeight.bold,
                                                                          color: Colors.green,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ],
                                                                ),
                                                                if (entry.ranges.length > 1)
                                                                  InkWell(
                                                                    onTap: () {
                                                                      entry.removeRange(rIndex);
                                                                      setState(() {});
                                                                    },
                                                                    borderRadius: BorderRadius.circular(4),
                                                                    child: const Padding(
                                                                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                                                      child: Row(
                                                                        children: [
                                                                          Icon(Icons.close, size: 14, color: Colors.red),
                                                                          SizedBox(width: 2),
                                                                          Text(
                                                                            'Remove',
                                                                            style: TextStyle(
                                                                              fontSize: 11,
                                                                              color: Colors.red,
                                                                              fontWeight: FontWeight.w600,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                              ],
                                                            ),
                                                            const SizedBox(height: 8),

                                                            // Start & End Book Number Inputs
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child: Column(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: [
                                                                      const Text(
                                                                        'Start Book Number',
                                                                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: grey5454),
                                                                      ),
                                                                      const SizedBox(height: 4),
                                                                      TextFormField(
                                                                        controller: range.startController,
                                                                        focusNode: range.startFocusNode,
                                                                        keyboardType: TextInputType.number,
                                                                        textInputAction: TextInputAction.next,
                                                                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                                                                        decoration: InputDecoration(
                                                                          hintText: 'e.g. 112',
                                                                          hintStyle: const TextStyle(color: grey8585, fontSize: 12),
                                                                          prefixIcon: const Icon(Icons.tag, size: 16, color: grey5454),
                                                                          filled: true,
                                                                          fillColor: whiteF7F7,
                                                                          border: OutlineInputBorder(
                                                                            borderRadius: BorderRadius.circular(8),
                                                                            borderSide: const BorderSide(color: whiteE6E6),
                                                                          ),
                                                                          enabledBorder: OutlineInputBorder(
                                                                            borderRadius: BorderRadius.circular(8),
                                                                            borderSide: const BorderSide(color: whiteE6E6),
                                                                          ),
                                                                          focusedBorder: const OutlineInputBorder(
                                                                            borderRadius: BorderRadius.all(Radius.circular(8)),
                                                                            borderSide: BorderSide(color: blue3F9D, width: 1.5),
                                                                          ),
                                                                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                          suffixIcon: IconButton(
                                                                            icon: const Icon(Icons.camera_alt_outlined, size: 16, color: blue3F9D),
                                                                            tooltip: 'Scan Start Book with Camera',
                                                                            padding: EdgeInsets.zero,
                                                                            constraints: const BoxConstraints(),
                                                                            onPressed: () async {
                                                                              final scanned = await WebCouponCameraScannerDialog.scanSingle(
                                                                                context,
                                                                                title: 'Scan Start Book Number',
                                                                                subtitle: coupon != null ? coupon.name : 'Align coupon barcode within frame',
                                                                                leafCount: coupon?.leafCount ?? 11,
                                                                                keepSeries: false,
                                                                              );
                                                                              if (scanned != null && scanned.isNotEmpty && context.mounted) {
                                                                                range.startController.text = scanned;
                                                                                setState(() {});
                                                                                range.endFocusNode.requestFocus();
                                                                              }
                                                                            },
                                                                          ),
                                                                        ),
                                                                        onFieldSubmitted: (_) {
                                                                          range.endFocusNode.requestFocus();
                                                                        },
                                                                        onChanged: (_) => setState(() {}),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                const SizedBox(width: 12),
                                                                Expanded(
                                                                  child: Column(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: [
                                                                      const Text(
                                                                        'End Book Number',
                                                                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: grey5454),
                                                                      ),
                                                                      const SizedBox(height: 4),
                                                                      TextFormField(
                                                                        controller: range.endController,
                                                                        focusNode: range.endFocusNode,
                                                                        keyboardType: TextInputType.number,
                                                                        textInputAction: TextInputAction.next,
                                                                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                                                                        decoration: InputDecoration(
                                                                          hintText: 'e.g. 2112',
                                                                          hintStyle: const TextStyle(color: grey8585, fontSize: 12),
                                                                          prefixIcon: const Icon(Icons.tag, size: 16, color: grey5454),
                                                                          filled: true,
                                                                          fillColor: whiteF7F7,
                                                                          border: OutlineInputBorder(
                                                                            borderRadius: BorderRadius.circular(8),
                                                                            borderSide: const BorderSide(color: whiteE6E6),
                                                                          ),
                                                                          enabledBorder: OutlineInputBorder(
                                                                            borderRadius: BorderRadius.circular(8),
                                                                            borderSide: const BorderSide(color: whiteE6E6),
                                                                          ),
                                                                          focusedBorder: const OutlineInputBorder(
                                                                            borderRadius: BorderRadius.all(Radius.circular(8)),
                                                                            borderSide: BorderSide(color: blue3F9D, width: 1.5),
                                                                          ),
                                                                          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                                                          suffixIcon: IconButton(
                                                                            icon: const Icon(Icons.camera_alt_outlined, size: 16, color: blue3F9D),
                                                                            tooltip: 'Scan End Book with Camera',
                                                                            padding: EdgeInsets.zero,
                                                                            constraints: const BoxConstraints(),
                                                                            onPressed: () async {
                                                                              final scanned = await WebCouponCameraScannerDialog.scanSingle(
                                                                                context,
                                                                                title: 'Scan End Book Number',
                                                                                subtitle: coupon != null ? coupon.name : 'Align coupon barcode within frame',
                                                                                leafCount: coupon?.leafCount ?? 11,
                                                                                keepSeries: false,
                                                                              );
                                                                              if (scanned != null && scanned.isNotEmpty && context.mounted) {
                                                                                range.endController.text = scanned;
                                                                                setState(() {});
                                                                              }
                                                                            },
                                                                          ),
                                                                        ),
                                                                        onFieldSubmitted: (_) {
                                                                          if (rIndex == entry.ranges.length - 1) {
                                                                            final newRange = entry.addRange();
                                                                            setState(() {});
                                                                            WidgetsBinding.instance.addPostFrameCallback((_) {
                                                                              newRange.startFocusNode.requestFocus();
                                                                            });
                                                                          } else {
                                                                            entry.ranges[rIndex + 1].startFocusNode.requestFocus();
                                                                          }
                                                                        },
                                                                        onChanged: (_) => setState(() {}),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ],
                                                            ),

                                                            // Range Live Calculation Preview
                                                            if (hasRange) ...[
                                                              const SizedBox(height: 8),
                                                              Builder(
                                                                builder: (_) {
                                                                  final totalBooks = rEnd - rStart + 1;
                                                                  final series = (coupon.serialNumber.trim().isNotEmpty
                                                                          ? coupon.serialNumber.trim()
                                                                          : coupon.name.split(' ').first)
                                                                      .toUpperCase();
                                                                  final leafCount = coupon.leafCount > 0 ? coupon.leafCount : 11;
                                                                  final firstLeafNum = (rStart * leafCount) - leafCount + 1;
                                                                  final lastLeafNum = rEnd * leafCount;
                                                                  final totalLeaves = totalBooks * leafCount;

                                                                  return Container(
                                                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                                    decoration: BoxDecoration(
                                                                      color: blueDBF3.withValues(alpha: 0.25),
                                                                      borderRadius: BorderRadius.circular(6),
                                                                      border: Border.all(color: blueADE6.withValues(alpha: 0.5)),
                                                                    ),
                                                                    child: Wrap(
                                                                      spacing: 12,
                                                                      runSpacing: 4,
                                                                      crossAxisAlignment: WrapCrossAlignment.center,
                                                                      children: [
                                                                        Container(
                                                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                                                          decoration: BoxDecoration(
                                                                            color: blue3F9D,
                                                                            borderRadius: BorderRadius.circular(4),
                                                                          ),
                                                                          child: Text(
                                                                            '$totalBooks Books',
                                                                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white),
                                                                          ),
                                                                        ),
                                                                        Text(
                                                                          '$totalLeaves Leafs ($leafCount / book)',
                                                                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: black1111),
                                                                        ),
                                                                        Row(
                                                                          mainAxisSize: MainAxisSize.min,
                                                                          children: [
                                                                            const Icon(Icons.qr_code_2, size: 14, color: blue3F9D),
                                                                            const SizedBox(width: 4),
                                                                            Text(
                                                                              'Books: $series$rStart ➔ $series$rEnd',
                                                                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: black1111),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        Row(
                                                                          mainAxisSize: MainAxisSize.min,
                                                                          children: [
                                                                            const Icon(Icons.receipt_long, size: 14, color: grey5454),
                                                                            const SizedBox(width: 4),
                                                                            Text(
                                                                              'Leaves: $series$firstLeafNum ➔ $series$lastLeafNum',
                                                                              style: const TextStyle(fontSize: 11, color: grey5454),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                            ],
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                  const SizedBox(height: 10),

                                                  // + Add Range (Start - End) Button for this Series
                                                  Align(
                                                    alignment: Alignment.centerLeft,
                                                    child: OutlinedButton.icon(
                                                      onPressed: () {
                                                        final newRange = entry.addRange();
                                                        setState(() {});
                                                        WidgetsBinding.instance.addPostFrameCallback((_) {
                                                         newRange.startFocusNode.requestFocus();
                                                        });
                                                      },
                                                      icon: const Icon(Icons.add, size: 16, color: blue3F9D),
                                                      label: const Text(
                                                        'Add Range',
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          fontWeight: FontWeight.w600,
                                                          color: blue3F9D,
                                                        ),
                                                      ),
                                                      style: OutlinedButton.styleFrom(
                                                        side: const BorderSide(color: blue3F9D),
                                                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),

                                        const SizedBox(height: 14),

                                        // + Add Another Coupon Series Button
                                        InkWell(
                                          onTap: () {
                                            provider.addSerializedTransferEntry();
                                            setState(() {});
                                            WidgetsBinding.instance.addPostFrameCallback((_) {
                                              final curEntries = provider.getSerializedTransferEntries();
                                              if (curEntries.isNotEmpty) {
                                                curEntries.last.startFocusNode.requestFocus();
                                              }
                                            });
                                          },
                                          borderRadius: BorderRadius.circular(10),
                                          child: Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.symmetric(vertical: 12),
                                            decoration: BoxDecoration(
                                              color: blueDBF3.withValues(alpha: 0.3),
                                              borderRadius: BorderRadius.circular(10),
                                              border: Border.all(color: blue3F9D.withValues(alpha: 0.4)),
                                            ),
                                            child: const Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(Icons.add_circle_outline, color: blue3F9D, size: 18),
                                                SizedBox(width: 8),
                                                Text(
                                                  'Add Another Coupon Series',
                                                  style: TextStyle(
                                                    color: blue3F9D,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),

                                        // Total Summary Banner
                                        if (grandTotalBooks > 0) ...[
                                          const SizedBox(height: 16),
                                          Container(
                                            padding: const EdgeInsets.all(14),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF0FDF4),
                                              borderRadius: BorderRadius.circular(10),
                                              border: Border.all(color: const Color(0xFFBBF7D0)),
                                            ),
                                            child: Row(
                                              children: [
                                                const Icon(Icons.check_circle_outline, color: Color(0xFF16A34A), size: 22),
                                                const SizedBox(width: 10),
                                                Expanded(
                                                  child: Text(
                                                    'Transfer Summary: $grandTotalBooks Total Books ready across $totalReadyCount range(s) to ${provider.selectedCashier?.staffName ?? "Selected Cashier"}',
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight: FontWeight.w600,
                                                      color: Color(0xFF15803D),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],

                                        const SizedBox(height: 20),

                                        // Submit Serialized Transfer Button
                                        SizedBox(
                                          width: double.infinity,
                                          height: 48,
                                          child: ElevatedButton.icon(
                                            onPressed: provider.isCouponTransferSubmitting
                                                ? null
                                                : () async {
                                              if (provider.selectedCashier == null) {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  const SnackBar(content: Text("Please select a cashier first"), backgroundColor: Colors.red),
                                                );
                                                return;
                                              }

                                              final entriesList = provider.getSerializedTransferEntries();
                                              if (entriesList.isEmpty) {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  const SnackBar(content: Text("Please add at least one coupon transfer"), backgroundColor: Colors.red),
                                                );
                                                return;
                                              }

                                              for (int idx = 0; idx < entriesList.length; idx++) {
                                                final item = entriesList[idx];
                                                if (item.coupon == null) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(content: Text("Please select a coupon series for Item #${idx + 1}"), backgroundColor: Colors.red),
                                                  );
                                                  return;
                                                }
                                                if (item.ranges.isEmpty) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(content: Text("Please add at least one range for ${item.coupon!.name}"), backgroundColor: Colors.red),
                                                  );
                                                  return;
                                                }
                                                for (int rIdx = 0; rIdx < item.ranges.length; rIdx++) {
                                                  final r = item.ranges[rIdx];
                                                  final s = int.tryParse(r.startController.text.trim());
                                                  final e = int.tryParse(r.endController.text.trim());
                                                  if (s == null || e == null || s <= 0 || e < s) {
                                                    final rangeLabel = item.ranges.length > 1 ? "Range #${rIdx + 1}" : "book range";
                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(content: Text("Please enter a valid $rangeLabel for ${item.coupon!.name} (Item #${idx + 1})"), backgroundColor: Colors.red),
                                                    );
                                                    return;
                                                  }
                                                }

                                                // Check overlapping ranges within the same series
                                                for (int r1 = 0; r1 < item.ranges.length; r1++) {
                                                  final s1 = int.parse(item.ranges[r1].startController.text.trim());
                                                  final e1 = int.parse(item.ranges[r1].endController.text.trim());
                                                  for (int r2 = r1 + 1; r2 < item.ranges.length; r2++) {
                                                    final s2 = int.parse(item.ranges[r2].startController.text.trim());
                                                    final e2 = int.parse(item.ranges[r2].endController.text.trim());
                                                    if (s1 <= e2 && s2 <= e1) {
                                                      ScaffoldMessenger.of(context).showSnackBar(
                                                        SnackBar(
                                                          content: Text("Overlapping ranges found in ${item.coupon!.name} (Range #${r1 + 1} and Range #${r2 + 1})"),
                                                          backgroundColor: Colors.red,
                                                        ),
                                                      );
                                                      return;
                                                    }
                                                  }
                                                }
                                              }

                                              int totalBooksToTransfer = 0;
                                              int totalRangesCount = 0;
                                              for (final item in entriesList) {
                                                for (final r in item.ranges) {
                                                  final s = int.parse(r.startController.text.trim());
                                                  final e = int.parse(r.endController.text.trim());
                                                  totalBooksToTransfer += (e - s + 1);
                                                  totalRangesCount++;
                                                }
                                              }

                                              final confirmed = await showDialog<bool>(
                                                context: context,
                                                builder: (ctx) => AlertDialog(
                                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                                  title: const Text('Confirm Serialized Transfer'),
                                                  content: SizedBox(
                                                    width: 480,
                                                    child: Column(
                                                      mainAxisSize: MainAxisSize.min,
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          'Transfer the following coupon ranges to Cashier "${provider.selectedCashier!.staffName}"?',
                                                          style: const TextStyle(fontSize: 14),
                                                        ),
                                                        const SizedBox(height: 12),
                                                        Container(
                                                          padding: const EdgeInsets.all(12),
                                                          decoration: BoxDecoration(
                                                            color: whiteF7F7,
                                                            borderRadius: BorderRadius.circular(8),
                                                            border: Border.all(color: whiteE6E6),
                                                          ),
                                                          child: ConstrainedBox(
                                                            constraints: const BoxConstraints(maxHeight: 280),
                                                            child: SingleChildScrollView(
                                                              child: Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  for (final item in entriesList)
                                                                    for (int rIdx = 0; rIdx < item.ranges.length; rIdx++)
                                                                      Builder(
                                                                        builder: (context) {
                                                                          final r = item.ranges[rIdx];
                                                                          final s = int.parse(r.startController.text.trim());
                                                                          final e = int.parse(r.endController.text.trim());
                                                                          final count = e - s + 1;
                                                                          final label = item.ranges.length > 1
                                                                              ? '${item.coupon!.name} (Range #${rIdx + 1}): $count books (#$s - #$e)'
                                                                              : '${item.coupon!.name}: $count books (#$s - #$e)';
                                                                          return Padding(
                                                                            padding: const EdgeInsets.symmetric(vertical: 3),
                                                                            child: Row(
                                                                              children: [
                                                                                const Icon(Icons.confirmation_number_outlined, size: 16, color: blue3F9D),
                                                                                const SizedBox(width: 8),
                                                                                Expanded(
                                                                                  child: Text(
                                                                                    label,
                                                                                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: black1111),
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          );
                                                                        },
                                                                      ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(height: 12),
                                                        Text(
                                                          'Total: $totalBooksToTransfer books across ${entriesList.length} coupon series ($totalRangesCount ${totalRangesCount == 1 ? "range" : "ranges"}).\nThis will generate all serialized coupon book records with their leaf barcodes.',
                                                          style: const TextStyle(fontSize: 12, color: grey5454),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () => Navigator.pop(ctx, false),
                                                      child: const Text('Cancel', style: TextStyle(color: grey5454)),
                                                    ),
                                                    ElevatedButton(
                                                      onPressed: () => Navigator.pop(ctx, true),
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor: blue3F9D,
                                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                                      ),
                                                      child: const Text('Confirm Transfer', style: TextStyle(color: Colors.white)),
                                                    ),
                                                  ],
                                                ),
                                              );

                                              if (confirmed == true && context.mounted) {
                                                provider.setCouponTransferSubmitting(true);
                                                final success = await provider.submitSerializedCouponTransferToCashier(context);
                                                provider.setCouponTransferSubmitting(false);
                                                if (success && mounted) {
                                                  setState(() {});
                                                }
                                              }
                                            },
                                            icon: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
                                            label: provider.isCouponTransferSubmitting
                                                ? const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                            )
                                                : const Text(
                                              'Submit Serialized Transfer to Cashier',
                                              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white),
                                            ),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: blue3F9D,
                                              elevation: 0,
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ] else ...[
                        // BULK / QUANTITY-BASED TRANSFER
                        const Text(
                          'Coupons',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w400,
                            color: black1111,
                          ),
                        ),
                        const SizedBox(height: 10),
                        provider.isFetchingCoupons
                            ? const Center(
                          child: Padding(
                            padding: EdgeInsets.all(40.0),
                            child: Column(
                              children: [
                                CircularProgressIndicator(
                                  color: blue3F9D,
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Loading coupons...',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: grey5454,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                            :
                        provider.couponTransferList.isEmpty
                            ? const Padding(
                          padding: EdgeInsets.all(10),
                          child: Text('No Coupons Available'),
                        )
                            : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: provider.couponTransferList.length,
                          itemBuilder: (context, index) {
                            final coupon = provider.couponTransferList[index];

                            final focusNode = provider.getCouponFocusNode(index);
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child:ProductsWidget(
                                controller: provider.couponQuantityControllers[coupon.couponId],
                                iconData: Icons.arrow_upward_outlined,
                                productColor: greenFFBA,
                                backgroundColor: Colors.white,
                                quantityBoxColor: whiteF7F7,
                                bottleText: coupon.name,
                                packageImagePath: 'assets/icons/package-received.png',
                                productId: coupon.couponId,

                                focusNode: focusNode,
                                fieldIndex: index,
                                onSubmitted: (_) =>
                                    provider.handleCouponEnterKey(fieldIndex: index),

                                onChanged: (value) {
                                  if (value.isNotEmpty && value.trim().isNotEmpty) {
                                    provider.checkCouponStockRealTime(
                                      coupon.couponId,
                                      coupon.name,
                                      value,
                                      context,
                                    );
                                  }
                                },
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),

                        Row(
                          children: [

                            Expanded(
                              child: ElevatedButton(
                                onPressed: provider.isValidating || provider.isCouponTransferSubmitting
                                    ? null
                                    : () async {
                                  if (provider.selectedCashier == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("Please select a cashier"),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                    return;
                                  }

                                  bool hasAtLeastOneCoupon = false;
                                  for (var controller in provider.couponQuantityControllers.values) {
                                    if (controller.text.isNotEmpty && controller.text.trim().isNotEmpty) {
                                      hasAtLeastOneCoupon = true;
                                      break;
                                    }
                                  }

                                  if (!hasAtLeastOneCoupon) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("Please enter at least one coupon quantity"),
                                        backgroundColor: Colors.orange,
                                      ),
                                    );
                                    return;
                                  }

                                  bool isValid = await provider.validateCouponStocksBeforeSubmit(context);
                                  if (!isValid) {
                                    return;
                                  }

                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertBox_ProcessCompletedStoreMnager(
                                        fromStoreManagerInventory: false,
                                        fromStoreManagerStockTransfer: false,
                                        stockTransferScreenForDriver: false,
                                        stockTransfer3ForStoreOperator: false,
                                        stockTransferScreenForSalesExecutive: false,
                                        stockTransferScreenForStoreManagerWeb: false,
                                        stockInventoryTransferScreenForStoreManagerWeb: true,
                                        onConfirm: () async {

                                          Navigator.pop(context);

                                          try {
                                            provider.setCouponTransferSubmitting(true);
                                            await provider.submitCouponTransfer(context);
                                            provider.setCouponTransferSubmitting(false);

                                          } catch (e) {
                                            print("Error in coupon transfer onConfirm: $e");
                                            provider.setCouponTransferSubmitting(false);
                                          }
                                        },
                                        onCancel: () {
                                          Navigator.pop(context);
                                        },
                                      );
                                    },
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: blue3F9D,
                                  padding: const EdgeInsets.symmetric(vertical: 15),
                                ),
                                child: provider.isValidating
                                    ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                    : const Text(
                                  'Submit',
                                  style: TextStyle(fontSize: 16, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
              
              if (provider.isCouponTransferSubmitting)
                Container(
                  color: Colors.transparent,
                  child: const Center(
                    child: Card(
                      child: Padding(
                        padding: EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(
                              color: blue3F9D,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Processing coupon transfer...',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class CashierSelectionWidget extends StatelessWidget {
  const CashierSelectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerWebProvider>(
      builder: (context, provider, child) {
        return Autocomplete<CashierModel>(
          optionsBuilder: (TextEditingValue textEditingValue) {
            if (provider.cashierList.isEmpty) {
              return const Iterable<CashierModel>.empty();
            }
            return provider.cashierList.where((CashierModel cashier) =>
                cashier.staffName.toLowerCase().contains(textEditingValue.text.toLowerCase()));
          },
          displayStringForOption: (CashierModel option) => option.staffName,

          fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: whiteE6E6),
              ),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: black1111),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                  border: InputBorder.none,
                  prefixIcon: const Icon(Icons.person_search_outlined, color: grey5454, size: 20),
                  hintText: "Select Cashier...",
                  hintStyle: const TextStyle(color: grey5454, fontSize: 13),
                  suffixIcon: InkWell(
                    onTap: () {
                      if (provider.selectedCashier != null) {
                        controller.clear();
                        provider.clearCashierSelection();
                        FocusScope.of(context).unfocus();
                      }
                    },
                    child: Icon(
                      provider.selectedCashier == null
                          ? Icons.keyboard_arrow_down
                          : Icons.close,
                      color: grey5454,
                    ),
                  ),
                ),
              ),
            );
          },

          optionsViewBuilder: (context, onSelected, options) {
            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4.0,
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                child: Container(
                  width: MediaQuery.of(context).size.width - 32,
                  constraints: const BoxConstraints(maxHeight: 250),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (BuildContext context, int index) {
                      final CashierModel option = options.elementAt(index);
                      return InkWell(
                        onTap: () => onSelected(option),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: greyEBEB),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.person_outline, size: 18, color: grey5454),
                              const SizedBox(width: 10),
                              Text(
                                option.staffName,
                                style: const TextStyle(fontSize: 14, color: black1111, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
          onSelected: (CashierModel selection) {
            provider.selectedCashier = selection;
            provider.notifyListeners();
            provider.fetchSelectedStaffCoupons(selection.staffId);
            FocusScope.of(context).unfocus();
          },
        );
      },
    );
  }
}

