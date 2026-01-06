import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Constants/my_functions.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../widget/containerWidget.dart';
import '../../../../SubscriberCustomer/PaymentPage/PaymentPageSubApp.dart';

class HotCoolDispenserScreen extends StatelessWidget {
  const HotCoolDispenserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              title: Text_Widget(text: "Hot & Cool Dispenser", fontSize: 18,fontweight: FontWeight.w500),
              centerTitle: true,
              backgroundColor:Colors.grey.withOpacity(0.10),
              leading: InkWell(
                  onTap: () {
                    back(context);
                  },
                  child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
              elevation: 0,
            ),
            Expanded(
              child: Stack(
                children: [
                  // Scrollable Content
                  SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        sizedBoxHT15,
                        CustomCarousel(),
                        sizedBoxHT15,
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
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "380 AED ",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey,
                                          decoration: TextDecoration
                                              .lineThrough, // Adds line above the text
                                        ),
                                      ),
                                      TextSpan(
                                        text: "25% off",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.red, // Sets the color to red
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    text: "Hot & Cool Dispenser ",
                                    style: TextStyle(
                                      color: Colors.black, // Black color
                                      fontSize: 16, // Font size 16
                                      fontWeight: FontWeight.w500, // Font weight 500
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                RichText(
                                  text: TextSpan(
                                    text: "1.5Ltr X 12Psc",
                                    style: TextStyle(
                                      color: Colors.grey, // Grey color
                                      fontSize: 13, // Font size 13
                                      fontWeight: FontWeight.w500, // Font weight 500
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end
                                ,
                                children: [
                                  FittedBox(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 20),
                                      height:55,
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
                                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                                          children: [
                                            Text(
                                              "Quantity",
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                            ),
                                            sizedBoxWT20,
                                            Consumer<CustomerProvider>(builder:
                                                (context, custController, child) {
                                              return Row(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      custController.decrement();
                                                    },
                                                    child: Container(
                                                      height: 25,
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
                                                    "${custController.quantityController}",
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
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text_Widget(
                          text:
                              "Enjoy the perfect temperature for every drink with our Hot and Cool Water Dispenser. Designed for convenience and efficiency, this dispenser offers:",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: Colors.black,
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
                        hot$CoolListWidgetSubApp(context),
                        SizedBox(
                          height: 15,
                        )
                      ],
                    ),
                  ),

                  // Fixed "Go to Cart" and "Buy Now" Buttons
                  // Positioned(
                  //   bottom: 0,
                  //   left: 0,
                  //   right: 0,
                  //   child:
                  //   Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Adjust spacing between the containers
                  //     children: [
                  //       // Go to Cart Container
                  //       Container(
                  //         height: height / 14,
                  //         width: width / 2.4,
                  //         padding: const EdgeInsets.symmetric(horizontal: 30), // Padding inside the container
                  //         decoration: BoxDecoration(
                  //           color: whiteFFFF, // White background
                  //           borderRadius: BorderRadius.circular(50), // Rounded corners
                  //           border: Border.all(color: whiteFFFF, width: 2), // White border
                  //         ),
                  //         child: Center(
                  //           child: Text_Widget( // Assuming Text_Widget exists and works properly
                  //             text: 'Go to Cart',
                  //             color: blue2C3F, // Blue text color
                  //             fontSize: 16,
                  //             fontweight: FontWeight.w600,
                  //           ),
                  //         ),
                  //       ),
                  //       // Buy Now Container
                  //       RoundedBlueButton(width: width/2, text: "Buy Now")
                  //     ],
                  //   ),
                  // ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment
                          .spaceEvenly, // Adjust spacing between the containers
                      children: [
                        // Go to Cart Container
                        Container(
                          height: height / 14,
                          width: width / 2.2,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30), // Padding inside the container
                          decoration: BoxDecoration(
                            color: whiteFFFF, // White background
                            borderRadius:
                                BorderRadius.circular(50), // Rounded corners
                            border: Border.all(
                                color: whiteFAFA, width: 2), // White border
                          ),
                          child: Center(
                            child: Text_Widget(
                              // Assuming Text_Widget exists and works properly
                              text: 'Add to Cart',
                              color: blue2C3F, // Blue text color
                              fontSize: 16,
                              fontweight: FontWeight.w600,
                              textOverflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        // Buy Now Container
                        RoundedBlueButton(
                          width: width / 2,
                          text: "Buy Now",
                          onPressed: () {
                            callNext(PaymentPageSubApp(), context);
                          },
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
    );
  }
}

class CustomCarousel extends StatelessWidget {
  final ValueNotifier<int> _currentIndex = ValueNotifier<int>(0);
  final List<String> images = [
    'assets/adminImages/hot&cooldispenser.png',
    'assets/adminImages/hot&cooldispenser.png',
  ];

  CustomCarousel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: height / 3,
            viewportFraction: 1.0,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            onPageChanged: (index, reason) {
              _currentIndex.value = index;
            },
          ),
          items: images.map((image) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    color: Colors.transparent,
                  ),
                  child: Image.asset(image, fit: BoxFit.fill),
                );
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        ValueListenableBuilder<int>(
          valueListenable: _currentIndex,
          builder: (context, currentIndex, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: images.asMap().entries.map((entry) {
                final bool isSelected = currentIndex == entry.key;
                return Container(
                  width: 8.0,
                  height: 8.0,
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.0),
                    color: isSelected
                        ? const Color(0xFF2F3897)
                        : Colors.grey.shade300,
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

List<String> bottleName = [
  "Riviere Manual Pump",
  "Mini Water Dispenser",
  "Fresh RiviereTissue",
  "5 Gallon Bottles",
];

List<String> Accessoriesimage1 = [
  "assets/miniwaterdispenser.png",
  "assets/RiviereManualPump.png",
  "assets/hot_and_cool_dispenser[1].png",
  "assets/RiviereTissue.png",
];

List<String> price = [
  "15 AED",
  "30 AED",
  "9 AED",
  "26.5 AED",
];

List<String> offer = [
  "16% off",
  "20% off",
  "25% off",
  "16% off",
];

List<String> AccessoriesMrp = [
  "18 AED",
  "37 AED",
  "12 AED",
  "31.5 AED",
];

List<bool> isItemAdded = [false, false, false, false]; // Track clicked status.
Widget hot$CoolListWidgetSubApp(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;
  return GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisExtent: 280,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
    ),
    itemCount: bottleName.length,
    itemBuilder: (context, index) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 3),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image at the top
                Container(
                  height: height / 5.56,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    image: DecorationImage(
                      image: AssetImage(Accessoriesimage1[index]),
                      fit: BoxFit.contain,
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: GestureDetector(
                        onTap: () async {
                          // Show GIF Animation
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
                          // Wait for 2 seconds
                          await Future.delayed(const Duration(seconds: 3));

                          // Close Dialog
                          Navigator.of(context).pop();

                          // Change the Icon
                          setState(() {
                            isItemAdded[index] = true;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.10),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: const Offset(2, 2),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: width / 19.45,
                            backgroundColor: Colors.transparent,
                            child: isItemAdded[index]
                                ? Image.asset(
                                    "assets/cartImageGreen.png",
                                    fit: BoxFit.contain,
                                    height: width / 16,
                                  )
                                : Icon(
                                    Icons.shopping_cart_outlined,
                                    color: Colors.black,
                                    size: width / 18.45,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: bottleName[index],
                        fontSize: 14,
                        fontweight: FontWeight.w400,
                        color: black1111,
                      ),

                      sizedBoxHT5,
                      // Price, MRP, and Offer
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            price[index],
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            AccessoriesMrp[index],
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          Flexible(
                            child: Text(
                              offer[index],
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: wt600,
                                color: Colors.red,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // "Buy Now" Button
                      Center(
                        child: SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () {
                              callNext(PaymentPageSubApp(), context);
                            },
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: BorderSide(
                                  color: Colors.grey.withOpacity(0.20)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(28),
                              ),
                            ),
                            child: Text(
                              "Buy Now",
                              style: GoogleFonts.poppins(
                                fontSize: width / 30.45,
                                fontWeight: FontWeight.w600,
                                color: blue3F9D,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
