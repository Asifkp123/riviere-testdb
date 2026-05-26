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
  bool _isExpanded = false;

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
            height: 250, // Responsive height
            child: FutureBuilder(
              future: Future.delayed(const Duration(milliseconds: 100)),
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
    final data = _extractCouponData(entry);
    final usedLeafCount = data.leafCount - data.currentStockInLeaf;
    final balance = data.currentStockInLeaf;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10, right: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          color: const Color(0xffFAFAFA),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 3,
              child: _buildCouponCard(
                imageUrl: data.imageUrl,
                title: data.name,
                totalLeafs: '${data.leafCount} Coupons',
                price: '${data.price} AED',
              ),
            ),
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

  Widget _buildSimpleCouponItem(MapEntry<String, dynamic> entry) {
    final data = _extractCouponData(entry);
    final usedLeafCount = data.leafCount - data.currentStockInLeaf;
    final balance = data.currentStockInLeaf;

    return Padding(
      padding: const EdgeInsets.only(right: 10, bottom: 5),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xffFAFAFA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xffE9E9E9)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              data.name,
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: const Color(0xff095BCC),
              ),
            ),
            const SizedBox(width: 8),
            _simpleStat(
                "Used", usedLeafCount.toString(), const Color(0xffE23939)),
            const SizedBox(width: 8),
            _simpleStat("Balance", balance.toString(), const Color(0xff34C759)),
          ],
        ),
      ),
    );
  }

  Widget _simpleStat(String label, String value, Color color) {
    return Row(
      children: [
        Text(
          "$label: ",
          style: GoogleFonts.poppins(
            fontSize: 8,
            fontWeight: FontWeight.w400,
            color: const Color(0xff545454),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }

  _CouponData _extractCouponData(MapEntry<String, dynamic> entry) {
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
    return _CouponData(imageUrl, name, leafCount, price, currentStockInLeaf);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.couponsData.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Coupon Status",
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xff111111),
              ),
            ),
            const SizedBox(height: 6),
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

    final allCouponEntries = widget.couponsData.entries.toList();
    final totalCoupons = allCouponEntries.length;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Coupon Status",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff111111),
                ),
              ),
              if (totalCoupons > 0)
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          _isExpanded = !_isExpanded;
                        });
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _isExpanded ? "View Less" : "View More",
                            style: GoogleFonts.poppins(
                              fontSize: 9,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff3F9DFF),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            _isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: const Color(0xff3F9DFF),
                            size: 12,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 15),
                    InkWell(
                      onTap: () => _showAllCouponsDialog(context),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "View All",
                            style: GoogleFonts.poppins(
                              fontSize: 9,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff3F9DFF),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward_ios,
                              color: Color(0xff3F9DFF), size: 8),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 6),
          _isExpanded
              ? Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: allCouponEntries
                      .map((entry) => SizedBox(
                            width: 380,
                            child: _buildCouponItem(entry),
                          ))
                      .toList(),
                )
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...allCouponEntries
                          .take(3)
                          .map((entry) => _buildSimpleCouponItem(entry))
                          .toList(),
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
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  SizedBox(
                      height: 30,
                      width: 30,
                      child: Image.asset("assets/Bottle.png")),
                  const SizedBox(width: 3),
                  Text(
                    used,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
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
          Container(
            width: 1,
            color: const Color(0xffE9E9E9),
            margin: const EdgeInsets.symmetric(vertical: 5),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                      height: 30,
                      width: 30,
                      child: Image.asset("assets/Bottle.png")),
                  const SizedBox(width: 3),
                  Text(
                    balance,
                    style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff34C759)),
                  ),
                ],
              ),
              Text(
                "balance",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff34C759),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

class _CouponData {
  final String imageUrl;
  final String name;
  final int leafCount;
  final double price;
  final int currentStockInLeaf;

  _CouponData(this.imageUrl, this.name, this.leafCount, this.price,
      this.currentStockInLeaf);
}
