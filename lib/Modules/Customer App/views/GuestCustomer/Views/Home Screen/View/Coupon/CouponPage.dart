import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import '../../../../../../../../Constants/my_functions.dart' as CupertinoIcons;
import '../../../../../../../../constants/my_functions.dart';
import '../../../BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';
import '../bestOfferScreen.dart';
import 'Widget/CouponList Widget.dart';

class CouponPageGuestApp extends StatelessWidget {
  List<String> downNmae = [
    "item",
    "item",
    "item",
    "item",
  ];
  CouponPageGuestApp({super.key});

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
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  callNextReplacement(BottomNavigationBarForGuestCustomerApp(), context);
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
                  fontSize: 18,
                ),
              ),
              backgroundColor: Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Center(
                      child: Text(
                        "Using coupons, you will be able to pay and receive \n"
                        "      our products at the lowest possible price.",
                        style: GoogleFonts.poppins(
                            fontWeight: wt300,
                            fontSize: width / 28.56,
                            color: Colors.black),
                      ),
                    ),

                    Stack(
                      children: [
                        Container(padding: EdgeInsets.all(10),
                          height: 450,
                          // color: Colors.red,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: List.generate(downNmae.length, (subIndex) {
                              return InkWell(
                                onTap: () {
                                  callNext(BestofferScreen(), context);
                                },
                                highlightColor: Colors.transparent,
                                splashColor: Colors.transparent,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    // Main Card Container with Shadow
                                    FittedBox(
                                      child: Container(margin: EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(28),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.10),
                                              spreadRadius: 0,
                                              blurRadius: 7,
                                              offset: Offset(0, 5),
                                            ),
                                          ],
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
                                            SizedBox(height: 20),
                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: 12,vertical: 15),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Buy 60 Five Gallon Bottle",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                  SizedBox(height: height / 130.78),
                                                  Container(
                                                    padding: EdgeInsets.symmetric(horizontal:8),
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(34),
                                                      color: Colors.red.withOpacity(0.15),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        "Add-Ons",
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 12,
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
                                                      fontSize: 15,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                  SizedBox(height: 2),
                                                  Text(
                                                    "COOLER FREE",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 15,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    // Overlapping Bottle Group Image
                                    Positioned(
                                      top: 45,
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
                                      left: width / 44.56,
                                      bottom: height / 2.80,
                                      child: Image.asset(
                                        "assets/gif/offer.gif",
                                        width: 120,
                                        height: 120,
                                      ),
                                    ),
                                  ],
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
          ],
        ),
      ),
    );
  }
}
