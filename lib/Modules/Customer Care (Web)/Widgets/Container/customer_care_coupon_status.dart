import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Modules/SalesManager/modalClass/coupenModel.dart';

class CustomerCareCouponStatus extends StatefulWidget {
  final Map<String, dynamic> couponsData;
  const CustomerCareCouponStatus({super.key, required this.couponsData});

  @override
  State<CustomerCareCouponStatus> createState() =>
      _CustomerCareCouponStatusState();
}

class _CustomerCareCouponStatusState extends State<CustomerCareCouponStatus> {
  // bool _isExpanded = false; // Removed per request

  void _showAllCouponsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        final allEntries = widget.couponsData.entries.toList();
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            "All Coupon Status",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Container(
            width: 500,
            // height: MediaQuery.of(context).size.height * 0.7, // Responsive height
            height: 250, // Responsive height
            child: FutureBuilder(
              future: Future.delayed(const Duration(milliseconds: 100)), // Short delay for loader visibility
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xff3F9DFF)),
                  );
                }
                
                if (allEntries.isEmpty) {
                  return Center(
                    child: Text(
                      "No coupons found",
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                  );
                }

                return ListView.builder(
                  // Removed shrinkWrap for better performance
                  physics: const BouncingScrollPhysics(),
                  itemCount: allEntries.length,
                  itemBuilder: (context, index) {
                    return _buildCouponItem(allEntries[index]);
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Close",
                  style: GoogleFonts.poppins(color: const Color(0xff3F9DFF))),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCouponItem(MapEntry<String, dynamic> entry) {
    // Handle both CouponModel objects and raw Map data
    String imageUrl = '';
    String name = 'Unknown Coupon';
    int leafCount = 0;
    double price = 0;
    int currentStockInLeaf = 0;

    final value = entry.value;
    if (value is CouponModel) {
      imageUrl = value.imageUrl;
      name = value.name;
      price = value.price;
      leafCount = value.totalLeaf;
      currentStockInLeaf = value.currentStock;
    } else if (value is Map<String, dynamic>) {
      imageUrl = value['IMAGE_URL']?.toString() ?? '';
      name = value['NAME']?.toString() ?? 'Unknown Coupon';
      leafCount = (value['TOTAL_LEAF'] ?? 0) is int
          ? value['TOTAL_LEAF']
          : int.tryParse(value['TOTAL_LEAF'].toString()) ?? 0;
      price = (value['PRICE'] ?? 0).toDouble();
      currentStockInLeaf = (value['CURRENT_STOCK'] ?? 0) is int
          ? value['CURRENT_STOCK']
          : int.tryParse(value['CURRENT_STOCK'].toString()) ?? 0;
    }
    final usedLeafCount = leafCount - currentStockInLeaf;
    final balance = currentStockInLeaf;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10, right: 10), // Added side padding for row separation
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        // width: 380, // Removed fixed width to allow flexing in Row
        decoration: BoxDecoration(
          color: const Color(0xffFAFAFA),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left Side: Coupon Info
            Expanded(
              flex: 3,
              child: _buildCouponCard(
                imageUrl: imageUrl,
                title: name,
                totalLeafs: '$leafCount Coupons',
                price: '$price AED',
              ),
            ),

            // Right Side: Used and Balance Stats
            Expanded(
              flex: 4,
              child: _leafUsedAndBalance(
                used: usedLeafCount.toString(),
                balance: balance.toString(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Check if couponsData is empty
    if (widget.couponsData.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Coupon Status",
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xff111111),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xffFAFAFA),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Center(
                child: Text(
                  "No coupon data available",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff545454),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Get all coupon entries
    final allCouponEntries = widget.couponsData.entries.toList();
    final totalCoupons = allCouponEntries.length;

    // Determine how many coupons to show (Fixed to 2, View All opens dialog)
    final couponsToShow = allCouponEntries.take(2).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Coupon Status",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff111111),
                ),
              ),
               if (totalCoupons > 0)
                Padding(
                  padding: const EdgeInsets.only(left: 10, bottom: 10, right: 10),
                  child: InkWell(
                    onTap: () => _showAllCouponsDialog(context),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Text(
                          "View All",
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff3F9DFF),
                          ),
                        ),
                        const SizedBox(height: 4),

                        const Icon(Icons.arrow_forward_ios, color: Color(0xff3F9DFF), size: 14),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),

          // Display visible coupons in a horizontal scrollable Row or Wrap to ensure they are side-by-side
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...couponsToShow.map((entry) => SizedBox(
                  width: 380, // Giving a fixed width for the row items to prevent stacking issues
                  child: _buildCouponItem(entry)
                )).toList(),
                
                // View All button moved to header per request
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCouponCard({
    required String imageUrl,
    required String title,
    required String totalLeafs,
    required String price,
  }) {
    return Row(
      children: [
        // Image
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl:
                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$imageUrl",
                  
              fit: BoxFit.cover,
              errorWidget: (context, url, error) => Container(
                color: Colors.grey[300],
                child: const Icon(Icons.image, size: 20, color: Colors.grey),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),

        // Text Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff095BCC),
                ),
              ),
              Text(
                totalLeafs,
                style: GoogleFonts.poppins(
                  fontSize: 9,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff545454),
                ),
              ),
              Text(
                price,
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff34C759),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _leafUsedAndBalance({
    required String used,
    required String balance,
  }) {
    return IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Used Section
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  // Replace with Image.asset("assets/bottleFilled_Img.png")
                  SizedBox(
                      height: 30,
                      width: 30,
                      child: Image.asset("assets/Bottle.png")),
                  const SizedBox(width: 3),
                  Text(
                    used,
                    style: GoogleFonts.poppins(
                      fontSize: 18, // Adjusted for mobile fit
                      fontWeight: FontWeight.w600,
                      color: const Color(0xffE23939),
                    ),
                  ),
                ],
              ),
              Text(
                "Used",
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xffE23939),
                ),
              )
            ],
          ),

          // Vertical Divider
          Container(
            width: 1,
            color: const Color(0xffE9E9E9),
            margin: const EdgeInsets.symmetric(vertical: 5),
          ),

          // Balance Section
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Replace with Image.asset("assets/bottleFilled_Img.png")
                  SizedBox(
                      height: 30,
                      width: 30,
                      child: Image.asset("assets/Bottle.png")),
                  const SizedBox(width: 3),
                  Text(
                    balance,
                    style: GoogleFonts.poppins(
                        fontSize: 18, // Adjusted for mobile fit
                        fontWeight: FontWeight.w600,
                        color: const Color(
                            0xff34C759) // Kept green as per your design snippet
                        ),
                  ),
                ],
              ),
              Text(
                "balance",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff34C759), // Red color for balance label
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
