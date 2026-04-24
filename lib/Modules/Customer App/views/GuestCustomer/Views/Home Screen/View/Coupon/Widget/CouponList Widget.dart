// location_selection_widget.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../../../../../../Constants/myColors.dart';
import '../../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../../Login Screen/registrationScreen.dart';
import '../../../../../../SubscriberCustomer/PaymentPage/PaymentPageSubApp.dart';
import '../../../../Payment/PaymentPageGuestApp.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

List<String> couponName = ["Coupon", "Coupon"];
List<String> secondText = [
  "28 5gal Bottles + Cooler",
  "28 5gal Bottles + Cooler"
];
List<String> trdText = [
  "28 Coupons + Cool Dispenser",
  "28 Coupons + Cool Dispenser"
];
List<String> buynow = ["Buy Now", "Buy Now", "Buy Now", "Buy Now"];
List<String> bottlefree = ["10 Bottles Free", "10 Bottles Free"];
List<String> price = ["420 AED", "420 AED"];
List<String> offerPrice = ["425 AED", "425 AED"];
List<String> backGroundImage = [
  "assets/CouponBackGroundImageCu.png",
  "assets/CouponBackGroundImageCu.png"
];

Widget CouponListWidget(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return Consumer<CustomerProvider>(
    builder: (context, couponPro, _) {
      final coupons = couponPro.specialCouponsList;

      if (couponPro.couponListLoader) {
        return const Center(child: CircularProgressIndicator());
      }

      if (coupons.isEmpty) {
        return const Center(child: Text("No coupons available"));
      }

      return ListView.builder(
        itemCount: coupons.length,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (context, index) {
          final coupon = coupons[index];

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                image: DecorationImage(
                  image: AssetImage(
                      backGroundImage[index % backGroundImage.length]),
                  fit: BoxFit.fill,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width / 30),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// LEFT SIDE
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: height / 44.55),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              coupon.couponName,
                              style: GoogleFonts.balooChettan2(
                                fontSize: width / 11.45,
                                fontWeight: wt800,
                                color: Colors.black,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              coupon.description,
                              style: GoogleFonts.poppins(
                                fontSize: width / 26.45,
                                fontWeight: wt800,
                                color: Colors.black,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "${coupon.numberOfBottles} Bottles • ${coupon.leafCount} Leafs",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: wt400,
                                color: Colors.black,
                              ),
                            ),
                            sizedBoxHT5,
                            Row(
                              children: [
                                Consumer<CustomerProvider>(
                                  builder: (context, custPro, _) {
                                    return ElevatedButton(
                                      onPressed: () async {
                                        if(custPro.isEnquiryLoading){
                                          return;
                                        }
                                        SharedPreferences prefs =
                                            await SharedPreferences
                                                .getInstance();
                                        String? custId =
                                            prefs.getString("customerId");
                                        String? registerType =
                                            prefs.getString("registerType");

                                        if (custId == null || custId.isEmpty) {
                                          custPro.getAllRegions();
                                          callNext(RegistrationscreenForCA(from: '',),
                                              context);
                                        } else {
                                          if (registerType == "TRUE") {
                                            custPro.addEnquiry(
                                              context,
                                              fromWhere: 'specific',
                                              productName: coupon.couponName,
                                              offerPrice: double.parse(coupon
                                                  .couponPrice
                                                  .toString()),
                                              productCategory: "coupons",
                                              productId: coupon.couponId,
                                              productPrice: double.parse(coupon
                                                  .couponPrice
                                                  .toString()),
                                              productImage: coupon.couponImage,
                                            );
                                          } else {
                                            custPro.addCustomerPhoneOrder(
                                              context,
                                              productPrice: coupon.couponPrice,
                                              productId: coupon.couponId,
                                              productCategory: 'coupons',
                                              offerPrice: coupon.couponPrice,
                                              productName: coupon.couponName,
                                              fromWhere: 'specific',
                                              productImage: coupon.couponImage,
                                            );
                                            // callNext(
                                            //     const PaymentpageGuestApp(), context);
                                          }
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: blue3F9D,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(25),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 37, vertical: 3),
                                      ),
                                      child: custPro.isCouponLoading(coupon.couponId)
                                          ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 3,
                                          color: clFFFFFF,
                                        ),
                                      )
                                          :Text(
                                        "BUY NOW",
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 12,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// RIGHT SIDE
                    Padding(
                      padding: const EdgeInsets.only(right: 34, top: 40),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xffD64700),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "${coupon.numberOfBottles} FREE",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: font12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Transform.translate(
                            offset: const Offset(23, 30),
                            child: Column(
                              children: [
                                Text(
                                  "AED ${coupon.couponOfferPrice}",
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 22.56,
                                    fontWeight: wt800,
                                    color: blue3F9D,
                                  ),
                                ),
                                Text(
                                  "AED ${coupon.couponPrice}",
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: wt400,
                                    color: blue3F9D,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
