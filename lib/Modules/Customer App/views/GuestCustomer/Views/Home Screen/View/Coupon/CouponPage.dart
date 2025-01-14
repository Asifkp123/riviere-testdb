import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/Home%20Screen/bestOfferLC.dart';
import 'package:riviere/constants/my_functions.dart';

import '../../../../../../../../Constants/my_functions.dart' as CupertinoIcons;
import 'Widget/CouponList Widget.dart';


class CouponPage extends StatelessWidget {
  List<String>downNmae=[
    "item",  "item",  "item",  "item",
  ];
   CouponPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              CupertinoIcons.back(context);
            },
            icon: Icon(
              Icons.arrow_back_ios,
              size: 18,
            ),
          ),
          centerTitle: true,
          title: Text(
            'Coupons',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: wt500,
              fontSize: width / 22.83,
            ),
          ),
          backgroundColor:Colors.grey.withOpacity(0.10),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Center(child: Text("Using coupons, you will be able to pay and receive \n"
                    "      our products at the lowest possible price.",
                style: GoogleFonts.poppins(
                  fontWeight: wt300,
                  fontSize: width/28.56,
                  color: Colors.black
                ),
                ),
                ),
                SizedBox(height: 23,),
                Stack(
                  children: [
                    Container(
                      height: height / 2.10,
                      color: Colors.transparent,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: List.generate(downNmae.length, (subIndex) {
                          return InkWell(
                            onTap:(){
                              callNext(BestOfferLC(), context);
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 8),
                              width: width / 1.55,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Main Card Container
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(28),
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Gradient Container
                                        Container(
                                          width: width / 1.50,
                                          height: height / 3.50,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Color(0xFFE0F7FA),
                                                Colors.blue.withOpacity(0.44),
                                              ],
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                            ),
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(28),
                                              topRight: Radius.circular(28),
                                            ),
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(28),
                                              topRight: Radius.circular(28),
                                            ),
                                            child: Image.asset(
                                              "assets/watterbackground.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ),
                                        // Spacer for the overlapped image
                                        SizedBox(height: 40),
                                        Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 12),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Buy 60 Five Gallon Bottle",
                                                style: GoogleFonts.poppins(
                                                  fontSize: width / 25.68,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              SizedBox(height: height / 130.78),
                                              Container(
                                                width: width / 5.68,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(34),
                                                  color: Colors.red.withOpacity(0.15),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    "Add-Ons",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: width / 29.99,
                                                      color: Color(0xffD64700).withOpacity(1),
                                                      fontWeight: wt400,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: height / 130.78),
                                              Text(
                                                "10 FIVE GALLON +",
                                                style: GoogleFonts.poppins(
                                                  fontSize: width / 25.68,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              SizedBox(height: 2),
                                              Text(
                                                "COOLER FREE",
                                                style: GoogleFonts.poppins(
                                                  fontSize: width / 25.68,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Overlapping Bottle Group Image
                                  Positioned(
                                    top: height / 17.2,
                                    child: Image.asset(
                                      "assets/bottleGroup.png",
                                      scale: 6.5,
                                    ),
                                  ),
                                  // Positioned Price Text
                                  Positioned(
                                    left: width / 2.56,
                                    bottom: height / 2.40,
                                    child: Text(
                                      "420 AED",
                                      style: GoogleFonts.balooChettan2(
                                        color: Colors.white,
                                        fontSize: font22,
                                        fontWeight: wt800,
                                      ),
                                    ),
                                  ),
                                  // Add the GIF Positioned on the left
                                  Positioned(
                                    left: width/44.56,
                                    bottom: height / 2.80,
                                    child: Image.asset(
                                      "assets/gif/offer.gif",
                                      width: 120,
                                      height: 120,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
                CouponListWidget(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
