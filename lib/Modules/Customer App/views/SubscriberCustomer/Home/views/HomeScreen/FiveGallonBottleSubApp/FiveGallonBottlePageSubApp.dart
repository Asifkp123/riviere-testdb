import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Home/views/bestOfferSC.dart';

import 'FiveGallonDetailsPageSubApp.dart';


class FiveGallonBottlePageSubApp extends StatelessWidget {
  List<String> downNmae = [
    "item", "item", "item", "item",
  ];
  FiveGallonBottlePageSubApp({super.key});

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
              centerTitle: true,
              title: Text(
                'Five Gallon Bottle',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
              leading: IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.black,
                  size: 18,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            // width: width,
                            height: height / 2.66,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/gallonBlueBackGround.png'),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 13, vertical: 49),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '5 Gallon\nBottles',
                                  style: GoogleFonts.poppins(
                                    fontSize: 34,
                                    fontWeight: wt700,
                                    color: Colors.white,
                                    height: 1.1,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Row(
                                  children: [
                                    Text(
                                      '6.5 AED ',
                                      style: GoogleFonts.poppins(
                                        fontSize: 15,
                                        fontWeight: wt600,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      '7 AED',
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        fontWeight: wt500,
                                        decoration: TextDecoration.lineThrough,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      '10% off',
                                      style: GoogleFonts.poppins(
                                          fontSize: 11,
                                          color: Colors.yellow,
                                          fontWeight: wt900
                                      ),
                                    ),
                                  ],
                                ),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: '20 AED ',
                                        style: GoogleFonts.poppins(
                                          fontSize: 15,
                                          color: Colors.black87,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      TextSpan(
                                        text: 'deposit amount',
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              sizedBoxHT10,
                                SizedBox(
                                  width: width / 2.20,
                                  height: 50,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      print("Navigating to FiveGallonBottleDetailsSubApp");
                                      callNext(FiveGallonBottleDetailsSubApp(), context);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: blue3F9D,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(34),
                                      ),
                  
                                    ),
                                    child: Text(
                                      'Order Nows',
                                      style: GoogleFonts.poppins(
                                        fontSize: width / 24,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                  
                                // SizedBox(
                                //   width: width / 2.20,
                                //   height: 50,
                                //   child: ElevatedButton(
                                //     onPressed: () {
                                //       print("move to ");
                                //       callNext(FiveGallonBottleDetailsSubApp(), context);
                                //     },
                                //     style: ElevatedButton.styleFrom(
                                //       backgroundColor: blue3F9D,
                                //       shape: RoundedRectangleBorder(
                                //         borderRadius: BorderRadius.circular(34),
                                //       ),
                                //     ),
                                //     child: Text(
                                //       'Order Now',
                                //       style: GoogleFonts.poppins(
                                //         fontSize: width / 24,
                                //         fontWeight: wt500,
                                //         color: Colors.white,
                                //       ),
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                          Positioned(
                            right: width/34.56,
                            top: height/34.56,
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                "420 AED",
                                style: GoogleFonts.balooChettan2(
                                    color: Colors.white,
                                    fontSize: font22,
                                    fontWeight: wt800
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height / 56.78),
                      Stack(
                        children: [
                          Container(padding: EdgeInsets.all(10),
                            height: height / 2.0,
                            //color: Colors.transparent,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: List.generate(downNmae.length, (subIndex) {
                                return Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    // Main Card Container with Shadow
                                    InkWell(
                                      onTap: () {
                                        callNext(BestOfferSC(), context);
                                      },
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
                                                      fontSize: 14,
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
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
