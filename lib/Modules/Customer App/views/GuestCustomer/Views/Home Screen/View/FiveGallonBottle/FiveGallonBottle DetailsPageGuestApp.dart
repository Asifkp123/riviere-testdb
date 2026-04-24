import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';

import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Login Screen/registrationScreen.dart';
import '../../../../../SubscriberCustomer/PaymentPage/PaymentPageSubApp.dart';
import '../../../AddToCart/AddToCartGuestApp.dart';
import '../../../Payment/PaymentPageGuestApp.dart';
import 'CustomFiveGallonCarousalGuestApp.dart';
import 'FiveGallonDownListGuestApp.dart';
import 'package:shared_preferences/shared_preferences.dart';


class FiveGallonBottleDetailsPageGuestApp extends StatelessWidget {
  const FiveGallonBottleDetailsPageGuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Consumer<CustomerProvider>(builder: (context, value, child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          appBar: AppBar(
            title: Text_Widget(
                text: "Five Gallon Bottle",
                fontSize: 18,
                fontweight: FontWeight.w500),
            centerTitle: true,
            backgroundColor: const Color(0xFFF9F9F9),
            leading: InkWell(
                onTap: () {
                  back(context);
                },
                child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
            elevation: 0,
          ),
          body: Stack(
            children: [
              // Scrollable Content
              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      sizedBoxHT20,
                      CustomCarouselGuestApp(),
                      sizedBoxHT25,
                      // Price and Details Section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            // crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "26.5 AED",
                                style: const TextStyle(
                                  fontSize: 29,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 17, vertical: 14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(26),
                                  border: Border.all(color: whiteF3F3),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: whiteF3F3,
                                      offset: Offset(0, -1),
                                      blurRadius: 16.6,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 13),
                                        child: Text_Widget(
                                          text: "Quantity",
                                          fontSize: font12,
                                          fontweight: wt500,
                                        ),
                                      ),
                                      const SizedBox(width: 20),
                                      InkWell(
                                        onTap: () {
                                          value.decrementFive();
                                        },
                                        child: CircleAvatar(
                                          maxRadius: 12,
                                          backgroundColor: blue8ED0,
                                          child: const Icon(Icons.remove,
                                              color: Colors.white),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text_Widget(
                                        text: value.fiveGallonBottleQuantity
                                            .toString(),
                                        fontSize: font16,
                                        fontweight: wt500,
                                      ),
                                      const SizedBox(width: 10),
                                      InkWell(
                                        onTap: () {
                                          value.incrementFive();
                                        },
                                        child: CircleAvatar(
                                          maxRadius: 12,
                                          backgroundColor: blue8ED0,
                                          child: const Icon(Icons.add,
                                              color: Colors.white),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Text(
                                '6.5 AED Bottle Price 7 AED',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                  fontWeight: wt400,
                                  fontSize: font17,
                                  color: Colors.black,
                                )),
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: "10% off",
                                fontSize: font18,
                                color: red04700,
                              ),
                            ],
                          ),
                          Text(
                            '20 AED Deposit amount',
                            style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                              fontWeight: wt400,
                              fontSize: font17,
                              color: Colors.black,
                            )),
                          ),
                          const SizedBox(height: 5),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text_Widget(
                        text:
                            "A five-gallon water bottle offers a large capacity of 18.9 liters,"
                            "variety of bottled water options, from crisp and refreshing spring "
                            "water to purified and electrolyte-enhanced varieties. Perfect for"
                            " everyday hydration, workouts, or stocking up for events. Enjoy"
                            " significant discounts on bulk purchases and exclusive offers on",
                        fontSize: font12,
                        fontweight: wt400,
                        color: black0000,
                        textAlign: TextAlign.justify,
                      ),
                      sizedBoxHT20,

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Container(
                              height: 1,
                              color: greyEDED,
                            ),
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "Similar Products",
                            fontSize: 14,
                            fontweight: FontWeight.w500,
                            color: grey5454,
                          ),
                          sizedBoxWT10,
                          Expanded(
                            child: Container(
                              height: 1,
                              color: greyEDED,
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT15,
                      GallonPageDownListWidget(context),
                    ],
                  ),
                ),
              ),

              // Fixed "Go to Cart" and "Buy Now" Buttons
              Positioned(
                bottom: 0,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Go to Cart Container
                    Consumer<CustomerProvider>(
                        builder: (context1,custPro,_) {
                        return Expanded(
                          child: InkWell(
                            onTap: () async {
                              SharedPreferences prefs = await SharedPreferences.getInstance();
                              String? custId =  prefs.getString("customerId");

                              if (custId == null || custId.isEmpty) {
                                custPro.getAllRegions();
                                callNext(RegistrationscreenForCA(from: '',), context);
                              }
                              else{
                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (_) {
                                    return Center(
                                      child:
                                      Image.asset("assets/gif/cartLoading.gif"),
                                    );
                                  },
                                );

                                Future.delayed(Duration(seconds: 3), () {
                                  Navigator.of(context).pop();
                                });
                              }
                            },
                            child: Container(
                              height: height / 18,
                              width: width / 2.4,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30), // Padding inside the container
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(color: whiteFFFF, width: 2),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 1,
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text_Widget(
                                  // Assuming Text_Widget exists and works properly
                                  text: 'Add to Cart',
                                  color: blue3F9D, // Blue text color
                                  fontSize: 14,
                                  fontweight: wt600,
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    ),
                    //
                    // Buy Now Container
                    sizedBoxWT16,
                    Consumer<CustomerProvider>(
                        builder: (context1,custPro,_) {
                        return Expanded(
                          child: InkWell(
                            onTap: () async {
                              // callNext(PaymentpageGuestApp(), context);
                              SharedPreferences prefs = await SharedPreferences.getInstance();
                              String? custId =  prefs.getString("customerId");
                              if (custId == null || custId.isEmpty) {
                                custPro.getAllRegions();
                                callNext(RegistrationscreenForCA(from: '',), context);
                              }
                              else{
                                callNext(PaymentPageSubApp(), context);
                              }
                            },
                            child: Container(
                              height: height / 18,
                              width: width / 2,
                              decoration: BoxDecoration(
                                color: blue2C3F, // Blue background
                                borderRadius:
                                    BorderRadius.circular(50), // Rounded corners
                              ),
                              child: Center(
                                child: Text(
                                  'Buy Now',
                                  style: TextStyle(
                                    color: Colors.white, // White text color
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

// class CustomCarousel extends StatefulWidget {
//   const CustomCarousel({Key? key}) : super(key: key);
//
//   @override
//   State<CustomCarousel> createState() => _CustomCarouselState();
// }
//
// class _CustomCarouselState extends State<CustomCarousel> {
//   int _currentIndex = 0;
//   final List<String> images = [
//     'assets/images/1_5ltr[1] (1).png',
//     'assets/images/1_5ltr[1] (1).png',
//     'assets/images/1_5ltr[1] (1).png',
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//     return Column(
//       children: [
//         CarouselSlider(
//           options: CarouselOptions(
//             height: height / 3,
//             viewportFraction: 1.0,
//             autoPlay: true,
//             autoPlayInterval: const Duration(seconds: 3),
//             autoPlayAnimationDuration: const Duration(milliseconds: 800),
//             autoPlayCurve: Curves.fastOutSlowIn,
//             onPageChanged: (index, reason) {
//               setState(() {
//                 _currentIndex = index;
//               });
//             },
//           ),
//           items: images.map((image) {
//             return Builder(
//               builder: (BuildContext context) {
//                 return Container(
//                   width: MediaQuery.of(context).size.width,
//                   margin: const EdgeInsets.symmetric(horizontal: 5.0),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(22),
//                       // color: const Color(0xFFE6F4F7),
//                       color: Colors.transparent),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Image.asset(
//                         image,
//                         fit: BoxFit.fill,
//                         scale: 2,
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             );
//           }).toList(),
//         ),
//         const SizedBox(height: 10),
//         // Updated carousel indicators
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: images.asMap().entries.map((entry) {
//             final bool isSelected = _currentIndex == entry.key;
//             return Container(
//               width: 8.0,
//               height: 8.0,
//               margin: const EdgeInsets.symmetric(horizontal: 4.0),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(4.0),
//                 color:
//                     isSelected ? const Color(0xFF2F3897) : Colors.grey.shade300,
//               ),
//               // duration: const Duration(milliseconds: 300), // Smooth transition
//               // curve: Curves.easeInOut,
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }
// }
