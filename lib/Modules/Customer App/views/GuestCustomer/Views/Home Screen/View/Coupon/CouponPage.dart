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
              scrolledUnderElevation: 0,
              leading: from =='home'?SizedBox():IconButton(
                onPressed: () {
                  back(context);
                },
                icon: const Icon(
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
                    const SizedBox(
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

                    Consumer<CustomerProvider>(
                        builder: (context,custPro,_) {
                        return  custPro.couponListLoader?const CircularProgressIndicator():
                        custPro.couponsDataList.isEmpty?const Text("No Coupons Available"):Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              height: 450,
                              // color: Colors.red,
                              child: ListView(
                                      scrollDirection: Axis.horizontal,
                                      children: List.generate(custPro.couponsDataList.length, (subIndex) {
                                        var item = custPro.couponsDataList[subIndex];
                                        return InkWell(
                                          onTap: () {
                                            if(custPro.similarCouponLoader){
                                              return;
                                            }
                                            custPro.fetchSimilarCoupons(item.couponId);
                                            callNext(BestOfferScreenForCoupons(couponData: item,), context);
                                          },
                                          highlightColor: Colors.transparent,
                                          splashColor: Colors.transparent,
                                          child: Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              // Main Card Container with Shadow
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
                                                      const SizedBox(height: 20),
                                                      Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 15),
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          children: [
                                                            Text(
                                                              "Buy ${item.numberOfBottles.toString()} Five Gallon Bottle",
                                                              style: GoogleFonts.poppins(
                                                                fontSize: 14,
                                                                fontWeight: FontWeight.w400,
                                                              ),
                                                            ),
                                                            SizedBox(height: height / 130.78),
                                                            Container(
                                                              padding: const EdgeInsets.symmetric(horizontal:8),
                                                              decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(34),
                                                                color: Colors.red.withOpacity(0.15),
                                                              ),
                                                              child: Center(
                                                                child: Text(
                                                                  "Add-Ons",
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: 12,
                                                                    color: const Color(0xffD64700).withOpacity(1),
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
                                                            const SizedBox(height: 2),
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
                                                // top: 45,
                                                child: Container(
                                                    width: width / 1.50,
                                                    child: Image.network(item.couponImage,fit: BoxFit.fitWidth,)),
                                              ),
                                              // Positioned Price Text
                                              Positioned(
                                                right: width/25.5,
                                                bottom: height / 2.26,
                                                child: Text(
                                                  "${item.couponPrice.toString()} AED",
                                                  style: GoogleFonts.balooChettan2(
                                                    color: Colors.white,
                                                    fontSize: font22,
                                                    fontWeight: wt800,
                                                  ),
                                                ),
                                              ),
                                              // Add the GIF Positioned on the left
                                              Positioned(
                                                left: 0,
                                                top: 1,
                                                child: Padding(
                                                  padding: const EdgeInsets.only(right: 8.0),
                                                  child: Image.asset(
                                                    "assets/gif/offer.gif",
                                                    width: 120,
                                                    height: 120,
                                                  ),
                                                ),
                                              ),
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
