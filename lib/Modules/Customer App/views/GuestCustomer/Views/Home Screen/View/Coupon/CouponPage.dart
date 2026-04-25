import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import '../../../../../../../../Constants/my_functions.dart' as CupertinoIcons;
import '../../../../../../../../constants/my_functions.dart';
import '../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';
import '../bestOfferScreen.dart';
import 'Widget/CouponList Widget.dart';
import 'package:provider/provider.dart';


class CouponPageGuestApp extends StatelessWidget {
  String from;
  List<String> downNmae = [
    "item",
    "item",
    "item",
    "item",
  ];
  CouponPageGuestApp({super.key,required this.from});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: Colors.white,
              leading: from == 'home'
                  ? const SizedBox()
                  : IconButton(
                onPressed: () => back(context),
                icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
              ),
              titleSpacing: 0,
              title: Text(
                'Coupons',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 19,
                ),
              ),
            ),
            Expanded(
              child: Consumer<CustomerProvider>(
                builder: (context, custPro, _) {
                  if (custPro.couponListLoader) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // Combine both lists if intended, or just use couponsDataList as per unified design
                  final allCoupons = [
                    ...custPro.couponsDataList,
                    // If specialCouponsList contains unique items not in couponsDataList:
                    ...custPro.specialCouponsList.where((sc) => !custPro.couponsDataList.any((c) => c.couponId == sc.couponId)),
                  ];

                  if (allCoupons.isEmpty) {
                    return const Center(child: Text("No Coupons Available"));
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.90, // Adjusted for card height
                    ),
                    itemCount: allCoupons.length,
                    itemBuilder: (context, index) {
                      final item = allCoupons[index];
                      double saveAmount = (item.couponPrice - item.couponOfferPrice).toDouble();
                      if (saveAmount < 0) saveAmount = 0;

                      return InkWell(
                        onTap: () {
                          if (custPro.similarCouponLoader) return;
                          custPro.fetchSimilarCoupons(item.couponId);
                          callNext(BestOfferScreenForCoupons(couponData: item), context);
                        },
                        highlightColor: Colors.transparent,
                        splashColor: Colors.transparent,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F9FF), // Light blue tint
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Top Image Section
                              Expanded(
                                flex: 4,
                                child: Stack(
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                        image: DecorationImage(
                                          image: NetworkImage(item.couponImage),
                                          fit: BoxFit.fitHeight,
                                        ),
                                      ),
                                    ),
                                    // "USE COUPON" Overlay
                                    Positioned(
                                      bottom: 10,
                                      left: 10,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.9),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          "USE COUPON",
                                          style: GoogleFonts.poppins(
                                            fontSize: 8,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xFF2C59A4),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Bottom Info Section
                              Expanded(
                                flex: 4,
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        item.couponName,
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        item.description,
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/CustomerApp/dirhamIcon.png",
                                            width: 14,
                                            height: 14,
                                            color: const Color(0xFF2C59A4),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            item.couponPrice.toStringAsFixed(2),
                                            style: GoogleFonts.poppins(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
                                              color: const Color(0xFF2C59A4),
                                            ),
                                          ),
                                          if((item.couponPrice - item.couponOfferPrice) <item.couponPrice) ...[
                                            const SizedBox(width: 8),
                                            const Text(
                                              "Save",
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            const SizedBox(width: 2),
                                            Image.asset(
                                              "assets/CustomerApp/dirhamIcon.png",
                                              width: 10,
                                              height: 10,
                                              color: Colors.grey,
                                            ),
                                            const SizedBox(width: 1),
                                            Text(
                                              saveAmount.toStringAsFixed(2),
                                              style: GoogleFonts.poppins(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}
