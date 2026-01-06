import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../widget/containerWidget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../Cart/cartpage_subscriber.dart';
import '../../PaymentPage/PaymentPageSubApp.dart';

class BestOfferSC extends StatelessWidget {
  const BestOfferSC({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> offerImg = [
      "assets/bottletank.png",
      "assets/bottletank.png",
      "assets/bottletank.png",
    ];
    List<String> bottleName = [
      "28 bottle + Cooler",
      "28 bottle + Cooler",
      "28 bottle + Cooler",
    ];
    List<String> coupenName = [
      "28 Coupons + Hot & Cool Dispenser",
      "28 Coupons + Hot & Cool Dispenser",
      "28 Coupons + Hot & Cool Dispenser",
    ];
    List<String> price = [
      "360 AED ",
      "360 AED ",
      "360 AED ",
    ];
    List<String> priceone = [
      "425 AED ",
      "425 AED ",
      "425 AED ",
    ];
    List<String> gallonFree = [
      "10 Gallon Free",
      "10 Gallon Free",
      "10 Gallon Free",
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,

      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Best Offers',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: Stack(children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        sizedBoxHT10,
                        Stack(
                          children: [
                            // Gradient background container
                            Container(
                              height: height / 2.5,
                              width: width,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                              ),
                              child: Image.asset(
                                "assets/bottle group.png",
                                fit: BoxFit.fill,
                              ),
                            ),

                            // Price text in the top-right corner
                            Positioned(
                              top: 10, // Adjust top positioning
                              right: 10, // Adjust right positioning
                              child: Text_Widget(
                                text: "365 AED",
                                color: Colors.white,
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),

                        // Stack(
                        //   children: [
                        //     // Gradient background container
                        //
                        //     Container(
                        //       height: height / 2.5,
                        //       width: width,
                        //       decoration: const BoxDecoration(
                        //         color: Colors.white,
                        //         borderRadius: BorderRadius.only(
                        //           topLeft: Radius.circular(20),
                        //           topRight: Radius.circular(20),
                        //         ),
                        //         // gradient: LinearGradient(
                        //         //   colors: [
                        //         //     Color(0xffB2F3FE),
                        //         //     Color(0xFFB2F3FE),
                        //         //     Color(0xFFB2F3FE),
                        //         //     Color(0xff35B0F6),
                        //         //     Color(0xFF96E3FF),
                        //         //     Color(0xFFB2F3FE),
                        //         //   ],
                        //         //   begin: Alignment.topLeft,
                        //         //   end: Alignment.bottomRight,
                        //         // ),
                        //       ),
                        //       child: Image.asset("assets/bottle group.png",fit: BoxFit.fill,),
                        //     ),
                        //
                        //   ],
                        // ),

                        // Price and Details Section
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Column
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "365 AED",
                                  style: const TextStyle(
                                    fontSize: 29,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Buy 56 Bottle 365 AED",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  height: height / 29,
                                  width: width / 4,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFF8E1),
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Add-Ons",
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFFD64700),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "8 FIVE GALLON +",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                Text(
                                  "DISPENSER FREE",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 10),
                            // Right Column
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: height / 15,
                                  width: width / 2.1,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(26),
                                    border:
                                        Border.all(color: const Color(0xFFEBEBEB)),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0x1F000000),
                                        offset: Offset(0, -1),
                                        blurRadius: 16.6,
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        const Padding(
                                          padding: EdgeInsets.only(left: 13),
                                          child: Text(
                                            "Quantity",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        Consumer<SubscriberProvider>(builder:
                                            (context, custController, child) {
                                          return Row(
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  custController.decrement();
                                                },
                                                child: Container(
                                                  height: 25,
                                                  width: 25,
                                                  decoration: BoxDecoration(
                                                      color: blue8ED0,
                                                      borderRadius:
                                                          BorderRadius.circular(20)),
                                                  child: Center(
                                                      child: Icon(Icons.remove,
                                                          color: Colors.white)),
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                "${custController.quantity}",
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              GestureDetector(
                                                onTap: () {
                                                  custController.increment();
                                                },
                                                child: Container(
                                                  height: 25,
                                                  width: 25,
                                                  decoration: BoxDecoration(
                                                      color: blue8ED0,
                                                      borderRadius:
                                                          BorderRadius.circular(20)),
                                                  child: Center(
                                                      child: Icon(Icons.add,
                                                          color: Colors.white)),
                                                ),
                                              ),
                                            ],
                                          );
                                        })
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // Description Text
                        Text(
                          "The perfect combination of a durable, reusable five-gallon water bottle and a sleek, compact mini water dispenser, designed to provide a convenient, eco-friendly, and space-saving solution for accessing fresh, clean drinking water, whether at home, in the office, or on the go.",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                        sizedBoxHT10,
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              BulletPoint(text: 'Unique Quality Of Minerals'),
                              BulletPoint(text: 'BPA Free Bottles'),
                              BulletPoint(text: 'Low Sodium'),
                              BulletPoint(text: 'BPA Free Bottles'),
                              BulletPoint(text: 'Free Home Delivery'),
                            ],
                          ),
                        ),
                        sizedBoxHT10,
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
                        ListView.builder(
                          shrinkWrap: true,
                          physics: ScrollPhysics(),
                          itemCount: coupenName.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.all(5),
                              child: Container(
                                  height: height / 5,
                                  width: width,
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: whiteF3F3),
                                    // border: Border.all(color: const Color(0xFFEBEBEB)),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: whiteFFFF,
                                        // color: Color(0x1F000000),
                                        offset: Offset(0, -1),
                                        blurRadius: 16.6,
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: height / 5.8,
                                            width: width / 3.5,
                                            decoration: BoxDecoration(
                                                image: DecorationImage(
                                                    image:
                                                        AssetImage(offerImg[index]),
                                                    fit: BoxFit.fill)),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(4),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(left: 100),
                                              child: Container(
                                                height: height / 25,
                                                width: width / 3.5,
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFFFF8E1),
                                                  borderRadius:
                                                      BorderRadius.circular(26),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    gallonFree[index],
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w400,
                                                      color: Color(0xFFD64700),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Text_Widget(
                                              text: bottleName[index],
                                              fontSize: 13,
                                              fontweight: FontWeight.w600,
                                              color: black1111,
                                            ),
                                            Text_Widget(
                                              text: coupenName[index],
                                              fontSize: 11,
                                              fontweight: FontWeight.w400,
                                              color: Color(0xff1C526A),
                                            ),
                                            // Text_Widget(text: price[index]+priceone[index], fontSize: 18,fontweight: FontWeight.w800,color: black1111,),
                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: price[
                                                        index], // The price text
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight: FontWeight.w800,
                                                      color: black1111,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: priceone[
                                                        index], // The price one text
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w400,
                                                      color: black1111,
                                                      decoration: TextDecoration
                                                          .lineThrough, // Adds a line above the text
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT10,

                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(left: 80),
                                              child: Container(
                                                height: height / 22,
                                                width: width / 3,
                                                decoration: BoxDecoration(
                                                  color: blue2C3F, // Blue background
                                                  borderRadius: BorderRadius.circular(
                                                      50), // Rounded corners
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    'Buy Now',
                                                    style: TextStyle(
                                                      color: Colors
                                                          .white, // White text color
                                                      fontSize: 16,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  )),
                            );
                          },
                        ),

                        sizedBoxHT25
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .spaceEvenly, // Adjust spacing between the containers
                    children: [
                      // Go to Cart Container
                      // Consumer<SubscriberController>(
                      //     builder: (context, subValue, child) {
                      //   return InkWell(
                      //     onTap: () {
                      //       // Show the dialog with the GIF
                      //       showDialog(
                      //         context: context,
                      //         barrierDismissible: false,
                      //         builder: (_) {
                      //           return Center(
                      //             child: Image.asset("assets/gif/cartLoading.gif"),
                      //           );
                      //         },
                      //       );
                      //
                      //       Future.delayed(Duration(seconds: 3), () {
                      //         Navigator.of(context).pop();
                      //         subValue.updateButtonText("Go to Cart");
                      //       });
                      //     },
                      //     child: Container(
                      //       height: height / 14,
                      //       width: width / 2,
                      //       padding: const EdgeInsets.symmetric(
                      //           horizontal: 30), // Padding inside the container
                      //       decoration: BoxDecoration(
                      //         color: whiteFFFF, // White background
                      //         borderRadius:
                      //             BorderRadius.circular(50), // Rounded corners
                      //         border: Border.all(
                      //             color: whiteFFFF, width: 2), // White border
                      //       ),
                      //       child: Center(
                      //         child: Text_Widget(
                      //           // Assuming Text_Widget exists and works properly
                      //           text: subValue.buttonText,
                      //           color: blue2C3F, // Blue text color
                      //           fontSize: 16,
                      //           fontweight: FontWeight.w600,
                      //         ),
                      //       ),
                      //     ),
                      //   );
                      // }),
                      Consumer<SubscriberProvider>(
                        builder: (context, subValue, child) {
                          return InkWell(
                            onTap: () {
                              if (subValue.buttonText == "Go to Cart") {
                                // Navigate to CartpageSubscriber
                                // Navigator.of(context).push(
                                //   MaterialPageRoute(
                                //       builder: (context) => CartpageSubscriber()),
                                // );
                              } else {
                                // Show the dialog with the GIF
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
                                  subValue.updateButtonText("Go to Cart");
                                });
                              }
                            },
                            child: Container(
                              height: height / 14,
                              width: width / 2,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30), // Padding inside the container
                              decoration: BoxDecoration(
                                color: whiteFFFF, // White background
                                borderRadius:
                                    BorderRadius.circular(50), // Rounded corners
                                border: Border.all(
                                    color: whiteFFFF, width: 2), // White border
                              ),
                              child: Center(
                                child: Text_Widget(
                                  // Assuming Text_Widget exists and works properly
                                  text: subValue.buttonText,
                                  color: blue2C3F, // Blue text color
                                  fontSize: 16,
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      // Buy Now Container
                      RoundedBlueButton(
                        width: width / 2,
                        text: "Buy Now",
                        onPressed: () {
                          callNext(PaymentPageSubApp(), context);
                        },
                      )
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class BulletPoint extends StatelessWidget {
  final String text;

  const BulletPoint({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
                const EdgeInsets.only(top: 5.0), // Adjust the bullet's position
            child: const Icon(
              Icons.circle,
              size: 8,
              color: blue2C3F,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w300,
                color: Colors.black, // Updated to a valid color
              ),
            ),
          ),
        ],
      ),
    );
  }
}
