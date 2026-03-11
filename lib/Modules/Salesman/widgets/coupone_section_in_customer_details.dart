import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Modules/SalesManager/modalClass/coupenModel.dart';

class CustomerDetailsCoupons extends StatefulWidget {
  final Map<String, dynamic> couponsData;
  const CustomerDetailsCoupons({super.key, required this.couponsData});

  @override
  State<CustomerDetailsCoupons> createState() => _CustomerDetailsCouponsState();
}

class _CustomerDetailsCouponsState extends State<CustomerDetailsCoupons> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    log("Copone dataaaaa ${widget.couponsData}");
    // Check if couponsData is empty
    if (widget.couponsData.isEmpty) {
      return Column(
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
      );
    }

    // Get all coupon entries
    final allCouponEntries = widget.couponsData.entries.toList();
    final totalCoupons = allCouponEntries.length;

    // Determine how many coupons to show
    final couponsToShow =
        _isExpanded ? allCouponEntries : allCouponEntries.take(2).toList();

    return Column(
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
            // Show "View More" button only if there are more than 2 coupons
            if (totalCoupons > 2)
              InkWell(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: Row(
                  children: [
                    Text(
                      _isExpanded ? "View Less" : "View More",
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xff3F9DFF),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      _isExpanded
                          ? Icons.keyboard_arrow_up
                          : Icons.arrow_forward_ios,
                      color: const Color(0xff3F9DFF),
                      size: 11,
                    )
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),

        // Display all visible coupons
        ...couponsToShow.map((entry) {
          // Handle both CouponModel objects and raw Map data
          String name = 'Unknown Coupon';
          int leafCount = 0;
          double price = 0;
          String couponImage = '';
          int currentStockInLeaf = 0;
          String region = '';
          String serialNumber = '';

          final value = entry.value;
          if (value is CouponModel) {
            // Data comes as CouponModel (e.g. from CustomerDetailsModel)
            name = value.name;
            price = value.price;
            leafCount = value.totalLeaf;
            currentStockInLeaf = value.currentStock;
            region = value.region;
            couponImage = value.imageUrl;
            // Try to extract serial number from coupon name (first character)
            serialNumber = name.isNotEmpty
                ? name.trim().substring(0, 1).toUpperCase()
                : '';
          } else if (value is Map<String, dynamic>) {
            // Data comes as raw Map (e.g. from Firestore directly)
            name = value['NAME']?.toString() ?? 'Unknown Coupon';
            leafCount = (value['TOTAL_LEAF'] ?? 0) is int
                ? value['TOTAL_LEAF']
                : int.tryParse(value['TOTAL_LEAF'].toString()) ?? 0;
            price = (value['PRICE'] ?? 0).toDouble();
            currentStockInLeaf = (value['CURRENT_STOCK'] ?? 0) is int
                ? value['CURRENT_STOCK']
                : int.tryParse(value['CURRENT_STOCK'].toString()) ?? 0;
            region = value['REGION']?.toString() ?? '';
            couponImage = value['IMAGE_URL']?.toString() ?? '';
            serialNumber =
                value['SERIAL_NUMBER']?.toString().trim().toUpperCase() ?? '';
          }
          final usedLeafCount = leafCount - currentStockInLeaf;

          final balance = currentStockInLeaf;

          log("Coupon: $name, Price: $price, Leaf Count: $leafCount, Used: $usedLeafCount, Balance: $balance");

          // final assetPath = _getCouponAssetPath(region, serialNumber);

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              width: double.infinity,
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
                      imageUrl: couponImage,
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
        }),
      ],
    );
  }

  /// Returns the normalized folder name for a given region string.
  /// E.g. "Al Barsha" → "al_barsha", "Abu Dhabi" → "abudhabi".
  static String _normalizeCouponRegion(String region) {
    final r = region.trim().toLowerCase();
    const regionMap = {
      'al barsha': 'al_barsha',
      'al_barsha': 'al_barsha',
      'abu dhabi': 'abudhabi',
      'abudhabi': 'abudhabi',
      'abu-dhabi': 'abudhabi',
      'ajman': 'ajman',
      'al ain': 'al ain',
      'al-ain': 'al ain',
      'alain': 'al ain',
      'dxb and srj': 'dxb and srj',
      'dxb & srj': 'dxb and srj',
      'dubai and sharjah': 'dxb and srj',
      'sharjah': 'dxb and srj',
      'dubai': 'dxb and srj',
      'fujairah': 'Fujairah',
    };
    return regionMap[r] ?? r;
  }

  /// Lookup table: maps (folderName, serialLetter) → asset path.
  /// Built from all known files in assets/coupon_offer_UPDATED/.
  static const Map<String, Map<String, String>> _couponAssets = {
    'al_barsha': {
      'A': 'assets/coupon_offer_UPDATED/al_barsha/A-COUPON-AED65.jpeg',
      'B': 'assets/coupon_offer_UPDATED/al_barsha/B-COUPON-AED155.jpeg',
      'C': 'assets/coupon_offer_UPDATED/al_barsha/C-COUPON-AED315.jpeg',
      'J': 'assets/coupon_offer_UPDATED/al_barsha/J-COUPON-AED425.jpeg',
      'N': 'assets/coupon_offer_UPDATED/al_barsha/N-COUPON-AED250.jpeg',
      'P': 'assets/coupon_offer_UPDATED/al_barsha/P-COUPON-AED500.jpeg',
    },
    'abudhabi': {
      'A': 'assets/coupon_offer_UPDATED/abudhabi/A-COUPON-AED65.jpg',
      'B': 'assets/coupon_offer_UPDATED/abudhabi/B-COUPON-AED160.jpg',
      'C': 'assets/coupon_offer_UPDATED/abudhabi/C-COUPON-AED320.jpg',
      'J': 'assets/coupon_offer_UPDATED/abudhabi/J-COUPON-AED425.jpg',
      'N': 'assets/coupon_offer_UPDATED/abudhabi/N-COUPON-AED250.jpeg',
      'P': 'assets/coupon_offer_UPDATED/abudhabi/P-COUPON-AED500.jpeg',
    },
    'ajman': {
      'A': 'assets/coupon_offer_UPDATED/ajman/A-COUPON-AED70.jpg',
      'B': 'assets/coupon_offer_UPDATED/ajman/B-COUPON-AED170.jpg',
      'C': 'assets/coupon_offer_UPDATED/ajman/C-COUPON-AED320.jpg',
      'J': 'assets/coupon_offer_UPDATED/ajman/J-COUPON-AED425.jpg',
      'N': 'assets/coupon_offer_UPDATED/ajman/N-COUPON-AED250.jpeg',
      'P': 'assets/coupon_offer_UPDATED/ajman/P-COUPON-AED500.jpeg',
    },
    'al ain': {
      'A': 'assets/coupon_offer_UPDATED/al ain/A-COUPON-AED60.jpg',
      'B': 'assets/coupon_offer_UPDATED/al ain/B-COUPON-AED150.jpg',
      'C': 'assets/coupon_offer_UPDATED/al ain/C-COUPON-AED300.jpg',
      'J': 'assets/coupon_offer_UPDATED/al ain/J-COUPON-AED375.jpg',
      'N': 'assets/coupon_offer_UPDATED/al ain/N-COUPON-AED250.jpeg',
      'P': 'assets/coupon_offer_UPDATED/al ain/P-COUPON-AED500.jpeg',
    },
    'dxb and srj': {
      'A': 'assets/coupon_offer_UPDATED/dxb and srj/A-COUPON-AED70.jpg',
      'B': 'assets/coupon_offer_UPDATED/dxb and srj/B-COUPON-AED175.jpeg',
      'C': 'assets/coupon_offer_UPDATED/dxb and srj/C-COUPON-AED350.jpg',
      'J': 'assets/coupon_offer_UPDATED/dxb and srj/J-COUPON-AED425.jpg',
      'N': 'assets/coupon_offer_UPDATED/dxb and srj/N-COUPON-AED250.jpeg',
      'P': 'assets/coupon_offer_UPDATED/dxb and srj/P-COUPON-AED500.jpeg',
    },
    'Fujairah': {
      'A': 'assets/coupon_offer_UPDATED/Fujairah/A-COUPON-AED65.jpeg',
      'B': 'assets/coupon_offer_UPDATED/Fujairah/B-COUPON-AED155.jpeg',
      'C': 'assets/coupon_offer_UPDATED/Fujairah/C-COUPON-AED315.jpeg',
      'J': 'assets/coupon_offer_UPDATED/Fujairah/J-COUPON-AED425.jpeg',
      'N': 'assets/coupon_offer_UPDATED/Fujairah/N-COUPON-AED250.jpeg',
      'P': 'assets/coupon_offer_UPDATED/Fujairah/P-COUPON-AED500.jpeg',
    },
  };

  /// Returns the local asset path for a coupon, or null if not found.
  static String? _getCouponAssetPath(String region, String serialNumber) {
    if (region.isEmpty || serialNumber.isEmpty) return null;
    final folder = _normalizeCouponRegion(region);
    final serial = serialNumber.trim().toUpperCase();
    log('CouponAsset lookup → folder: "$folder", serial: "$serial"');
    return _couponAssets[folder]?[serial];
  }

  Widget _buildCouponCard({
    required String? imageUrl,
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
            child: imageUrl != null
                ? CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey[300],
                      child:
                          const Icon(Icons.image, size: 20, color: Colors.grey),
                    ),
                  )
                // Image.asset(
                //     imageUrl,
                //     fit: BoxFit.cover,
                //     errorBuilder: (context, error, stackTrace) => Container(
                //       color: Colors.grey[300],
                //       child:
                //           const Icon(Icons.image, size: 20, color: Colors.grey),
                //     ),
                //   )
                : Container(
                    color: Colors.grey[300],
                    child:
                        const Icon(Icons.image, size: 20, color: Colors.grey),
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
