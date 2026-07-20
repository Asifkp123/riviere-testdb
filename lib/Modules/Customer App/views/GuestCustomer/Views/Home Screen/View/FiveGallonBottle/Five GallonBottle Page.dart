import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../bestOfferScreen.dart';
import 'FiveGallonBottle DetailsPageGuestApp.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';


class FiveGallonBottlePageGuestApp extends StatelessWidget {
  List<String> downNmae = [
    "item", "item", "item", "item",
  ];
  FiveGallonBottlePageGuestApp({super.key});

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
                  fontSize: 17,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.black,
                  size: 18,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            Expanded(child:
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    sizedBoxHT20,
                    Stack(
                      children: [
                        FittedBox(
                          child: Container(
                            width: width,
                            height:270,
                            decoration: BoxDecoration(
                              image: const DecorationImage(
                                image: AssetImage('assets/gallonBlueBackGround.png'),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT29,
                                Text(
                                  '5 Gallon\nBottles',
                                  style: GoogleFonts.poppins(
                                    fontSize: 34,
                                    fontWeight: wt700,
                                    color: Colors.white,
                                    height: 1.1,
                                  ),
                                ),
                                const SizedBox(height: 8),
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
                                    const SizedBox(width: 8),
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
                                sizedBoxHT20,
                                // SizedBox(
                                //   width: width / 2.20,
                                //   height: 50,
                                //   child: ElevatedButton(
                                //     onPressed: () {
                                //       // callNext(const FiveGallonBottleDetailsPageGuestApp(), context);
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
                        ),
                        Positioned(
                          right: width/34.56,
                          top: height/34.56,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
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
                    Stack(
                      children: [
                        Consumer<CustomerProvider>(
                            builder: (context,custPro,_) {
                              return  custPro.productFiveGallonLoader?const Padding(
                                padding: EdgeInsets.only(top: 12.0),
                                child: Center(child: CircularProgressIndicator()),
                              ):
                              custPro.productFiveGallonList.isEmpty?const Center(child: Text("No Bottles Available")):Stack(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(0),
                                    height: 450,
                                    // color: Colors.red,
                                    child: ListView(
                                      scrollDirection: Axis.horizontal,
                                      children: List.generate(custPro.productFiveGallonList.length, (subIndex) {
                                        var item = custPro.productFiveGallonList[subIndex];
                                        return InkWell(
                                          onTap: () async {
                                            SharedPreferences prefs = await SharedPreferences.getInstance();
                                            String? custId = prefs.getString("customerId");
                                            String? region = prefs.getString("region");

                                            if(custPro.similarFiveGallonLoader){
                                              return;
                                            }
                                            custPro.fetchSimilarFiveGallon(region!,item.productId);
                                            callNext(BestOfferScreenForFiveGallon(accessoryData: item,), context);
                                          },
                                          highlightColor: Colors.transparent,
                                          splashColor: Colors.transparent,
                                          child: Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              FittedBox(
                                                child: Container(margin: const EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius: BorderRadius.circular(28),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black.withOpacity(0.10),
                                                        spreadRadius: 0,
                                                        blurRadius: 7,
                                                        offset: const Offset(0, 5),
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
                                                              const Color(0xFFE0F7FA),
                                                              Colors.blue.withOpacity(0.44),
                                                            ],
                                                            begin: Alignment.centerLeft,
                                                            end: Alignment.centerRight,
                                                          ),
                                                          borderRadius: const BorderRadius.only(
                                                            topLeft: Radius.circular(28),
                                                            topRight: Radius.circular(28),
                                                          ),
                                                        ),
                                                        child: ClipRRect(
                                                          borderRadius: const BorderRadius.only(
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
                                                      // const SizedBox(height: 20),
                                                      Padding(
                                                        padding: const EdgeInsets.only(left: 12,right: 12,bottom: 15),
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          children: [
                                                            // Text(
                                                            //   "Buy Five Gallon Bottle",
                                                            //   style: GoogleFonts.poppins(
                                                            //     fontSize: 14,
                                                            //     fontWeight: FontWeight.w400,
                                                            //   ),
                                                            // ),
                                                            // SizedBox(height: height / 130.78),
                                                            // Container(
                                                            //   padding: const EdgeInsets.symmetric(horizontal:8),
                                                            //   decoration: BoxDecoration(
                                                            //     borderRadius: BorderRadius.circular(34),
                                                            //     color: Colors.red.withOpacity(0.15),
                                                            //   ),
                                                            //   child: Center(
                                                            //     child: Text(
                                                            //       "Add-Ons",
                                                            //       style: GoogleFonts.poppins(
                                                            //         fontSize: 12,
                                                            //         color: const Color(0xffD64700).withOpacity(1),
                                                            //         fontWeight: wt400,
                                                            //       ),
                                                            //     ),
                                                            //   ),
                                                            // ),
                                                            // SizedBox(height: height / 130.78),
                                                            Text(
                                                              "${item.productName}",
                                                              style: GoogleFonts.poppins(
                                                                fontSize: 15,
                                                                fontWeight: FontWeight.w400,
                                                              ),
                                                            ),
                                                            Text(
                                                              "${item.price} AED",
                                                              style: GoogleFonts.poppins(
                                                                fontSize: 15,
                                                                fontWeight: FontWeight.w400,
                                                              ),
                                                            ),
                                                            // const SizedBox(height: 2),
                                                            // Text(
                                                            //   "COOLER FREE",
                                                            //   style: GoogleFonts.poppins(
                                                            //     fontSize: 15,
                                                            //     fontWeight: FontWeight.w400,
                                                            //   ),
                                                            // ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              // Overlapping Bottle Group Image
                                              Positioned(
                                                top: 120,
                                                child: Container(
                                                    width: width / 1.50,
                                                    height: height/4.5,
                                                    child: Image.network(item.productImage,fit: BoxFit.fitHeight,
                                                      errorBuilder: (context, error, stackTrace) {
                                                        return Container(
                                                          color: Colors.grey[200],
                                                          child: const Icon(
                                                            Icons.broken_image_outlined,
                                                            color: Colors.grey,
                                                            size: 32,
                                                          ),
                                                        );
                                                      },
                                                    )),
                                              ),
                                              // Positioned Price Text
                                              // Positioned(
                                              //   right: width/25.5,
                                              //   bottom: height / 2.26,
                                              //   child: Text(
                                              //     "${item.offerPrice.toString()} AED",
                                              //     style: GoogleFonts.balooChettan2(
                                              //       color: Colors.white,
                                              //       fontSize: font22,
                                              //       fontWeight: wt800,
                                              //     ),
                                              //   ),
                                              // ),
                                              // Add the GIF Positioned on the left
                                              // Positioned(
                                              //   left: 0,
                                              //   top: 1,
                                              //   child: Padding(
                                              //     padding: const EdgeInsets.only(right: 8.0),
                                              //     child: Image.asset(
                                              //       "assets/gif/offer.gif",
                                              //       width: 120,
                                              //       height: 120,
                                              //     ),
                                              //   ),
                                              // ),
                                            ],
                                          ),
                                        );
                                      }),
                                    ),

                                  ),
                                ],
                              );
                            }
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            )
          ],
        ),
      ),
    );
  }
}
