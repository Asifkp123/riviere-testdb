// location_selection_widget.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import '../../../../../../../../../Constants/myColors.dart';


List<String> couponName = ["Coupon", "Coupon"];
List<String> secondText = ["28 5gal Bottles + Cooler", "28 5gal Bottles + Cooler"];
List<String> trdText = ["28 Coupons + Cool Dispenser", "28 Coupons + Cool Dispenser"];
List<String> buynow = ["Buy Now", "Buy Now", "Buy Now", "Buy Now"];
List<String> bottlefree = ["10 Bottles Free", "10 Bottles Free"];
List<String> price = ["420 AED", "420 AED"];
List<String> offerPrice = ["425 AED", "425 AED"];
List<String> backGroundImage = ["assets/CouponBackGroundImageCu.png", "assets/CouponBackGroundImageCu.png"];

Widget CouponListWidgetLogInApp(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return Container(
    // height: height,
    color: Colors.white,
    child: ListView.builder(
      itemCount: couponName.length,
      shrinkWrap: true,
      physics: ScrollPhysics(),
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 8),
          width: width * 0.14,
          height: height / 4.55,
          decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              image: AssetImage(backGroundImage[index]),
              fit: BoxFit.fill,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width / 18.67, vertical: height / 44.55),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      couponName[index],
                      style: GoogleFonts.balooChettan2(
                        fontSize: width / 12.56,
                        fontWeight: wt800,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      secondText[index],
                      style: GoogleFonts.poppins(
                        fontSize: width / 26.56,
                        fontWeight: wt800,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      trdText[index],
                      style: GoogleFonts.poppins(
                        fontSize: width / 29.56,
                        fontWeight: wt400,
                        color: Colors.black,
                      ),
                    ),
                    sizedBoxHT20,
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue3F9D,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 38, vertical: 12),
                      ),
                      child: Text(
                        buynow[index],
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: width / 7.56, top: height / 28.56),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Color(0xffD64700).withOpacity(1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        bottlefree[index],
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: font12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(width/22.67, height/23.56),
                      child: Column(
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            offerPrice[index],
                            style: GoogleFonts.poppins(
                              fontSize: width / 20.56,
                              fontWeight: wt800,
                              color: blue3F9D,
                            ),
                          ),
                          SizedBox(height: 4), // Space between price and offer price
                          Text(
                            price[index],
                            style: GoogleFonts.poppins(
                              fontSize: width / 30.56,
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
        );
      },
    ),
  );
}
