import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../GuestCustomer/Views/Home Screen/View/Coupon/CouponPage.dart';
import '../../../../../GuestCustomer/Views/Home Screen/View/FiveGallonBottle/Five GallonBottle Page.dart';
import '../../bottleProductDetailsScreenSubscribed_CA.dart';
import '../../hot&coolDispenserSC.dart';

// Lists for different price details
final List<String> lastListNames = [
  "Hot & Cool Dispenser",
  "1.5 Litter x 12 Pieces",
];

final List<String> actualPrices = [
  "365",
  "275",

];

final List<String> originalPrices = [
  "400",
  "300",

];
final List<Widget> pages = [
  HotCoolDispenserSC(),
  BottleProductDetailsScreenSubscribedCA(),

];

final List<String> offerPercentages = [
  "8.75% off",
  "8.33% off",

];

final List<String> image = [
  "assets/hot_and_cool_dispenser[1].png",
  "assets/emptybottleHo.png",
];

Widget LastListSubApp() {
  return LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final height = constraints.maxWidth;
      return Container(
        height: width * 0.7,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.all(width * 0.02),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                callNext(pages[index], context);
              },
              child: Container(
                width: width * 0.5,
                margin: EdgeInsets.only(right: width * 0.02),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(width * 0.03),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Image
                    Stack(
                      children: [
                        Container(
                          height: width * 0.37,
                          margin: EdgeInsets.symmetric(
                            vertical: width * 0.05,
                            horizontal: width * 0.02,
                          ),
                          child: Center(
                            child: Image.asset(
                              image[index],
                              scale: 4,
                            ),
                          ),
                        ),
                        Positioned(
                          left: width/89.56,
                          bottom: height / 4.80,
                          child: Image.asset(
                            "assets/gif/offer.gif",
                            width: 80,
                            height: 80,
                          ),
                        ),
                      ],
                    ),
                    // Product Details
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Product Name
                          Text(
                            lastListNames[index],
                            style: GoogleFonts.poppins(
                              fontSize: width * 0.04,
                              fontWeight: wt400,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: width * 0.01),
                          // Original Price and Offer Row
                          Row(
                            children: [
                              // Current Price
                              Text(
                                actualPrices[index],
                                style: GoogleFonts.poppins(
                                  fontSize: width * 0.039,
                                  fontWeight: wt600,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Text(
                                originalPrices[index],
                                style: GoogleFonts.poppins(
                                  fontSize: width * 0.035,
                                  color: Colors.grey,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              Text(
                                offerPercentages[index],
                                style: GoogleFonts.poppins(
                                  fontSize: width * 0.035,
                                  color: Color(0xffD64700),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          itemCount: pages.length,
        ),
      );
    },
  );
}
