import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../widget/containerWidget.dart';
import '../../AddToCart/AddToCartGuestApp.dart';
import '../../Payment/PaymentPageGuestApp.dart';


class HotCoolDispenserScreen extends StatelessWidget {
  const HotCoolDispenserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> offerImg = [
      "assets/Bottle.png",
      "assets/miniwaterdispenser.png",
      "assets/bottleFilled_Img.png",
      "assets/adminImages/tissue.png",
    ];
    List<String> bottleName = [
      "Riviere Manual Pump",
      "Mini Water Dispenser",
      "Riviere Tissue",
      "5 Gallon Bottles",
      "5 Gallon Bottles",
    ];
    List<String> coupenName = [
      "assets/icons/success_cart.png",
      "assets/icons/default_cart.png",
      "assets/icons/default_cart.png",
      "assets/icons/default_cart.png",

    ];
    List<String> price = [
      "15 AED ",
      "30 AED ",
      "9 AED ",
      "26.5 AED ",
      "26.5 AED ",
    ];
    List<String> gallonFree = [
      "15 AED ",
      "30 AED ",
      "9 AED ",
      "26.5 AED ",
      "26.5 AED ",
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        backgroundColor:whiteFFFF,
        appBar: AppBar(
          title: Text_Widget(text: "Hot & Cool Dispenser", fontSize: 18,fontweight: FontWeight.w500),
          centerTitle: true,
          backgroundColor: const Color(0xFFF9F9F9),
          // backgroundColor: greyF9F9,
          leading: InkWell(
            onTap: () {
              back(context);
            },
              child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
          elevation: 0,
        ),
        body:
        Stack(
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
                                    decoration: TextDecoration.lineThrough, // Adds line above the text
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
                                color: Colors.black,  // Black color
                                fontSize: 16,          // Font size 16
                                fontWeight: FontWeight.w500,  // Font weight 500
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          RichText(
                            text: TextSpan(
                              text: "1.5Ltr X 12Psc",
                              style: TextStyle(
                                color: Colors.grey,  // Grey color
                                fontSize: 13,         // Font size 13
                                fontWeight: FontWeight.w500,  // Font weight 500
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: height / 15,
                            width: width / 2.1,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(26),
                              border: Border.all(color: const Color(0xFFEBEBEB)),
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
                                  Consumer<CustomerController>(
                                      builder: (context,custController,child) {
                                        return Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                custController.decrement();
                                              },
                                              child: Container(
                                                height:25,
                                                width:25 ,
                                                decoration: BoxDecoration(
                                                    color: blue8ED0,
                                                    borderRadius: BorderRadius.circular(20)
                                                ),
                                                child: Center(child: Icon(Icons.remove, color: Colors.white)),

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
                                                height:25,
                                                width:25 ,
                                                decoration: BoxDecoration(
                                                    color: blue8ED0,
                                                    borderRadius: BorderRadius.circular(20)
                                                ),
                                                child: Center(child: Icon(Icons.add, color: Colors.white)),

                                              ),
                                            ),
                                          ],
                                        );
                                      }
                                  )

                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text_Widget(
                    text: "Enjoy the perfect temperature for every drink with our Hot and Cool Water Dispenser. Designed for convenience and efficiency, this dispenser offers:",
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
                  GridView.builder(
                    itemCount: offerImg.length,
                    physics: ScrollPhysics(),
                    shrinkWrap: true,
      
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 5,
                      crossAxisSpacing: 5,
                      childAspectRatio: 0.85
                    ),
                    itemBuilder: (context, index) {
                      return Container(
                        height: 500,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color:whiteF3F3),
                          // border: Border.all(color: const Color(0xFFEBEBEB)),
                          boxShadow: const [
                            BoxShadow(
                              color: whiteF3F3,
                              // color: Color(0x1F000000),
                              offset: Offset(0, -1),
                              blurRadius: 16.6,
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT20,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 80,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(image: AssetImage(offerImg[index])),
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.2),
                                          offset: Offset(2, 2),
                                          blurRadius: 6,
                                        ),
                                      ],
                                    ),
                                    child: CircleAvatar(
                                      backgroundColor: Colors.white,
                                      radius: 10,
                                      child: Image(
                                        image: AssetImage(coupenName[index]),
                                        height: 20,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Text_Widget(
                                text: bottleName[index],
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Text_Widget(text: gallonFree[index], fontSize: 14),
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: price[index],
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.grey,
                                            decoration: TextDecoration.lineThrough,
                                          ),
                                        ),
                                        TextSpan(
                                          text: " 20% off",
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT5,
                              sizedBoxWT15,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: InkWell(
                              onTap:() {
                                callNext(PaymentpageGuestApp(), context);
                              },
                              child: Container(
                                  height: height / 20,
                                  width: width,
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(100),
                                    border: Border.all(color: Color(0x1F000000)),
                                  ),
                                  child: Center(
                                    child: Text_Widget(
                                      text: "Buy Now",
                                      fontSize: 12,
                                      fontweight: FontWeight.w600,
                                      color: blue2C3F,
                                    ),
                                  ),
                                ),
                            ),
                          )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 32,)
                ],
              ),
            ),
      
      
            // Fixed "Go to Cart" and "Buy Now" Buttons
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child:
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Adjust spacing between the containers
                children: [
                  // Go to Cart Container
                  InkWell(
                    onTap: () {
                      callNext(addToCartGuestApp(), context);
                    },
                    child: Container(
                      height: height / 14,
                      width: width / 2.4,
                      padding: const EdgeInsets.symmetric(horizontal: 30), // Padding inside the container
                      decoration: BoxDecoration(
                        color: whiteFFFF, // White background
                        borderRadius: BorderRadius.circular(50), // Rounded corners
                        border: Border.all(color: whiteFFFF, width: 2), // White border
                      ),
                      child: Center(
                        child: Text_Widget( // Assuming Text_Widget exists and works properly
                          text: 'Go to Cart',
                          color: blue2C3F, // Blue text color
                          fontSize: 16,
                          fontweight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  // Buy Now Container
                  InkWell(
                    onTap: () {
                      callNext(PaymentpageGuestApp(), context);
                    },
                      child: RoundedBlueButton(width: width/2, text: "Buy Now"))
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
    'assets/adminImages/bottlerack.png',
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


//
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
//     'assets/adminImages/bottlerack.png',
//     'assets/adminImages/hot&cooldispenser.png',
//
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
//             height: height/3,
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
//                       color: Colors.transparent
//                   ),
//                   child: Image.asset(image, fit: BoxFit.fill),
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
//               width:  8.0,
//               height: 8.0,
//               margin: const EdgeInsets.symmetric(horizontal: 4.0),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(4.0),
//                 color: isSelected
//                     ? const Color(0xFF2F3897)
//                     : Colors.grey.shade300,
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
