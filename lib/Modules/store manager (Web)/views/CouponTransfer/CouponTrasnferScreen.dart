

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
import 'coupon_transfer_report_screen.dart';

class CouponTransferScreen extends StatefulWidget {
  final String regionId;
  const CouponTransferScreen({super.key, required this.regionId});

  @override
  State<CouponTransferScreen> createState() => _CouponTransferScreenState();
}

class _CouponTransferScreenState extends State<CouponTransferScreen> {
  bool isSerializedTransfer = true;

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
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isSerializedTransfer = true;
                                    });
                                  },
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
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isSerializedTransfer = false;
                                    });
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
                                    const Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Serialized Book Range Transfer',
                                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: black1111),
                                        ),
                                        Text(
                                          'Select a coupon series and define the book range to issue',
                                          style: TextStyle(fontSize: 12, color: grey5454),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),

                                // Select Coupon Series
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
                                      value: provider.selectedTransferCoupon,
                                      hint: const Text(
                                        'Choose a coupon series...',
                                        style: TextStyle(color: grey5454, fontSize: 13),
                                      ),
                                      items: provider.couponTransferList.map((coupon) {
                                        final seriesName = (coupon.serialNumber.trim().isNotEmpty
                                                ? coupon.serialNumber.trim()
                                                : coupon.name.split(' ').first)
                                            .toUpperCase();
                                        final leafCount = coupon.leafCount > 0 ? coupon.leafCount : 11;
                                        return DropdownMenuItem<CouponModel>(
                                          value: coupon,
                                          child: Row(
                                            children: [
                                              Text(
                                                coupon.name,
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
                                        provider.selectTransferCoupon(val);
                                        setState(() {});
                                      },
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 18),

                                // Book Number Range Inputs
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Start Book Number',
                                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: grey5454),
                                          ),
                                          const SizedBox(height: 6),
                                          TextFormField(
                                            controller: provider.transferStartBookController,
                                            keyboardType: TextInputType.number,
                                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                            decoration: InputDecoration(
                                              hintText: 'e.g. 34503',
                                              hintStyle: const TextStyle(color: grey8585, fontSize: 13),
                                              prefixIcon: const Icon(Icons.tag, size: 18, color: grey5454),
                                              filled: true,
                                              fillColor: whiteF7F7,
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                                borderSide: const BorderSide(color: whiteE6E6),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                                borderSide: const BorderSide(color: whiteE6E6),
                                              ),
                                              focusedBorder: const OutlineInputBorder(
                                                borderRadius: BorderRadius.all(Radius.circular(10)),
                                                borderSide: BorderSide(color: blue3F9D, width: 1.5),
                                              ),
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                            ),
                                            onChanged: (_) => setState(() {}),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'End Book Number',
                                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: grey5454),
                                          ),
                                          const SizedBox(height: 6),
                                          TextFormField(
                                            controller: provider.transferEndBookController,
                                            keyboardType: TextInputType.number,
                                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                            decoration: InputDecoration(
                                              hintText: 'e.g. 34552',
                                              hintStyle: const TextStyle(color: grey8585, fontSize: 13),
                                              prefixIcon: const Icon(Icons.tag, size: 18, color: grey5454),
                                              filled: true,
                                              fillColor: whiteF7F7,
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                                borderSide: const BorderSide(color: whiteE6E6),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10),
                                                borderSide: const BorderSide(color: whiteE6E6),
                                              ),
                                              focusedBorder: const OutlineInputBorder(
                                                borderRadius: BorderRadius.all(Radius.circular(10)),
                                                borderSide: BorderSide(color: blue3F9D, width: 1.5),
                                              ),
                                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                            ),
                                            onChanged: (_) => setState(() {}),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 18),

                                // Calculation Preview Banner
                                Builder(
                                  builder: (_) {
                                    final start = int.tryParse(provider.transferStartBookController.text.trim());
                                    final end = int.tryParse(provider.transferEndBookController.text.trim());
                                    final coupon = provider.selectedTransferCoupon;

                                    if (start != null && end != null && start > 0 && end >= start && coupon != null) {
                                      final totalBooks = end - start + 1;
                                      final series = (coupon.serialNumber.trim().isNotEmpty
                                              ? coupon.serialNumber.trim()
                                              : coupon.name.split(' ').first)
                                          .toUpperCase();
                                      final leafCount = coupon.leafCount > 0 ? coupon.leafCount : 11;
                                      final firstLeafNum = (start * leafCount) - leafCount + 1;
                                      final lastLeafNum = end * leafCount;
                                      final totalLeaves = totalBooks * leafCount;

                                      return Container(
                                        padding: const EdgeInsets.all(14),
                                        decoration: BoxDecoration(
                                          color: blueDBF3.withValues(alpha: 0.25),
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(color: blueADE6.withValues(alpha: 0.4)),
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                  decoration: BoxDecoration(
                                                    color: blue3F9D,
                                                    borderRadius: BorderRadius.circular(6),
                                                  ),
                                                  child: Text(
                                                    '$totalBooks Books to Issue',
                                                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white),
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                  decoration: BoxDecoration(
                                                    color: whiteFFFF,
                                                    borderRadius: BorderRadius.circular(6),
                                                    border: Border.all(color: whiteE6E6),
                                                  ),
                                                  child: Text(
                                                    '$totalLeaves Total Leafs ($leafCount per book)',
                                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: black1111),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 10),
                                            Row(
                                              children: [
                                                const Icon(Icons.qr_code_2, size: 16, color: blue3F9D),
                                                const SizedBox(width: 6),
                                                Text(
                                                  'Book Barcodes: $series$start  ➔  $series$end',
                                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: black1111),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            Row(
                                              children: [
                                                const Icon(Icons.receipt_long, size: 16, color: grey5454),
                                                const SizedBox(width: 6),
                                                Text(
                                                  'Leaf Barcodes: $series$firstLeafNum  ➔  $series$lastLeafNum',
                                                  style: const TextStyle(fontSize: 12, color: grey5454),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                    return const SizedBox.shrink();
                                  },
                                ),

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
                                      if (provider.selectedTransferCoupon == null) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text("Please select a coupon series"), backgroundColor: Colors.red),
                                        );
                                        return;
                                      }
                                      final s = int.tryParse(provider.transferStartBookController.text.trim());
                                      final e = int.tryParse(provider.transferEndBookController.text.trim());
                                      if (s == null || e == null || s <= 0 || e < s) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text("Please enter a valid Start and End book range"), backgroundColor: Colors.red),
                                        );
                                        return;
                                      }

                                      final confirmed = await showDialog<bool>(
                                        context: context,
                                        builder: (ctx) => AlertDialog(
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                          title: const Text('Confirm Serialized Transfer'),
                                          content: Text(
                                            'Transfer ${e - s + 1} books ($s to $e) of series "${provider.selectedTransferCoupon!.name}" to Cashier "${provider.selectedCashier!.staffName}"?\n\nThis will generate all ${e - s + 1} coupon books with their respective leaf barcodes.',
                                            style: const TextStyle(fontSize: 14),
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

                                      if (confirmed == true) {
                                        provider.setCouponTransferSubmitting(true);
                                        final success = await provider.submitSerializedCouponTransferToCashier(context);
                                        provider.setCouponTransferSubmitting(false);
                                        if (success) {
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

