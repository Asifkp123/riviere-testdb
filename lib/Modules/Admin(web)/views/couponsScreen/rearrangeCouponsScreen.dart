import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class RearrangeCouponsScreen extends StatelessWidget {
  const RearrangeCouponsScreen({super.key});

  Future<void> _handleSaveOrder(BuildContext context) async {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    final bool success = await adminProvider.saveCouponOrder();

    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Coupon order for '${adminProvider.rearrangeRegionName}' saved successfully!",
            style: GoogleFonts.inter(color: Colors.white),
          ),
          backgroundColor: Colors.green.shade700,
          duration: const Duration(seconds: 2),
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Failed to save coupon order. Please try again.",
            style: GoogleFonts.inter(color: Colors.white),
          ),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isWeb = screenWidth > 600;

    return Consumer<AdminProvider>(
      builder: (context, adminProvider, _) {
        final regionName = adminProvider.rearrangeRegionName;
        final orderedCoupons = adminProvider.rearrangeCouponsList;
        final isSaving = adminProvider.isSavingCouponOrder;

        return Scaffold(
          backgroundColor: whiteF7F7,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: Appbar_Widget(
              title: "Rearrange Coupon Order - $regionName",
              fontSize: 16,
              fontWeight: wt600,
              onBackPressed: () => Navigator.pop(context),
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isWeb ? 32 : 12,
              vertical: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Instruction header bar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: blue3F9D, size: 22),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text_Widget(
                          text:
                              "Drag items up/down or use arrow buttons to set the display sequence for $regionName. Click 'Save Order' when done.",
                          fontSize: 13,
                          fontweight: wt400,
                          color: grey5454,
                        ),
                      ),
                      const SizedBox(width: 12),
                      PrimaryButton_Widget(
                        text: isSaving ? "Saving..." : "Save Order",
                        fontSize: 14,
                        fontweight: wt600,
                        width: 130,
                        height: 42,
                        onPressed: isSaving ? null : () => _handleSaveOrder(context),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT15,

                // Reorderable Coupon Cards List
                Expanded(
                  child: orderedCoupons.isEmpty
                      ? Center(
                          child: Text_Widget(
                            text: "No coupons available to rearrange.",
                            fontSize: 15,
                            fontweight: wt500,
                            color: grey5454,
                          ),
                        )
                      : ReorderableListView.builder(
                          itemCount: orderedCoupons.length,
                          onReorder: (oldIndex, newIndex) {
                            adminProvider.reorderCoupons(oldIndex, newIndex);
                          },
                          proxyDecorator: (child, index, animation) {
                            return Material(
                              elevation: 6,
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                              child: child,
                            );
                          },
                          itemBuilder: (context, index) {
                            final coupon = orderedCoupons[index];
                            final imageUrl = (coupon['COUPON_IMAGE'] ?? '').toString();
                            final name = (coupon['NAME'] ?? '').toString();
                            final series = (coupon['SERIAL_NUMBER'] ?? '').toString();
                            final leafCount = (coupon['LEAF_COUNT'] ?? 0).toString();
                            final symbol = (coupon['SYMBOL'] ?? 'AED').toString();
                            final couponPrice = (coupon['COUPON_PRICE'] ?? 0).toString();

                            return Container(
                              key: ValueKey(coupon['DOC_ID'] ?? 'coupon_$index'),
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade200),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.03),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  )
                                ],
                              ),
                              child: Row(
                                children: [
                                  // Order Position Badge
                                  Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: blue3F9D.withOpacity(0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        "#${index + 1}",
                                        style: GoogleFonts.inter(
                                          color: blue3F9D,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),

                                  // Thumbnail Image
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: imageUrl.isNotEmpty
                                        ? Image.network(
                                            imageUrl.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', ''),
                                            width: 50,
                                            height: 50,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) => Container(
                                              width: 50,
                                              height: 50,
                                              color: Colors.grey.shade200,
                                              child: const Icon(Icons.confirmation_number, color: grey5454),
                                            ),
                                          )
                                        : Container(
                                            width: 50,
                                            height: 50,
                                            color: Colors.grey.shade200,
                                            child: const Icon(Icons.confirmation_number, color: grey5454),
                                          ),
                                  ),
                                  const SizedBox(width: 14),

                                  // Coupon Info
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          name.isNotEmpty ? name : "Unnamed Coupon",
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 15,
                                            color: black1111,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          "Series: $series • Leaves: $leafCount",
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12,
                                            color: grey5454,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Price Badge
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.green.shade50,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(color: Colors.green.shade200),
                                    ),
                                    child: Text(
                                      "$symbol $couponPrice",
                                      style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                        color: Colors.green.shade800,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),

                                  // Reorder Drag Handle
                                  ReorderableDragStartListener(
                                    index: index,
                                    child: const MouseRegion(
                                      cursor: SystemMouseCursors.grab,
                                      child: Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Icon(
                                          Icons.drag_handle,
                                          color: grey5454,
                                          size: 22,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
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
