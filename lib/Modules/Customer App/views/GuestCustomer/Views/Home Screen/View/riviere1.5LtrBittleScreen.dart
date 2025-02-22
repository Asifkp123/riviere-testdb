import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/fontSize.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../AddToCart/AddToCartGuestApp.dart';
import '../../Payment/PaymentPageGuestApp.dart';


class BottleProductDetailsScreenGuestCA extends StatelessWidget {
  const BottleProductDetailsScreenGuestCA({super.key});


  @override
  Widget build(BuildContext context) {
    List<String> BottleName = [
      "Riviere 1.5 Ltr x 12 Psc",
      "Riviere 200 ml",
      "Riviere 330 ml",
      "Riviere 500 ml",
    ];
    List<String> BottleCount = [
      "Riviere 1.5 Ltr x 12 Psc",
      "Riviere 200ml x 1 Psc ",
      "Riviere 330ml x 24 Psc ",
      "Riviere 500 ml x 24 pcs ",
    ];

    List<String> Bottleimage = [
      "assets/images/1_5ltr[1] (1).png",
      "assets/images/1_5ltr[1] (1).png",
      "assets/images/1_5ltr[1] (1).png",
      "assets/images/1_5ltr[1] (1).png",
    ];

    List<String> BottlePrice = [
      "10 AED",
      "1 AED",
      "10 AED",
      "310 AED",
    ];
    List<String> BottleOffer = [
      "25% off",
      "20% off",
      "25% off",
      "20% off",
    ];
    List<String> BottleMrp = [
      "11 AED",
      "1.1 AED",
      "12 AED",
      "12 AED",
    ];
    List<bool> isItemAdded = [false, false, false, false];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    print(width);

    return Scaffold(
      backgroundColor:whiteFFFF,

      body:
      SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              title: Text_Widget(text: "Riviere 1.5 Ltr Bottle", fontSize: 18,fontweight: FontWeight.w500),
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
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          sizedBoxHT20,
                          CustomCarousel(),
                          sizedBoxHT25,
                          // Price and Details Section
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Left Column
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "10 AED",
                                    style: const TextStyle(
                                      fontSize: 29,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Row(
                                    children: [
                                      Text('11 AED',style: GoogleFonts.poppins(textStyle: TextStyle(
                                          decoration: TextDecoration.lineThrough,
                                          fontWeight: wt400,
                                          fontSize: font21,
                                          color: grey9B9B,)),),
                                      sizedBoxWT10,
                                      Text_Widget(text:  "10% off", fontSize: font18,color: red04700,),
                                    ],
                                  ),

                                  const SizedBox(height: 10),
                                  RichText(
                                    text: TextSpan(
                                      text: "RIVIERE Small Bottles",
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
                                        color: grey9B9B,  // Grey color
                                        fontSize: 13,         // Font size 13
                                        fontWeight: FontWeight.w500,  // Font weight 500
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Consumer<MainProvider>(
                                      builder: (context,value,child) {
                                        return FittedBox(
                                          child: Container(
                                            padding: EdgeInsets.symmetric(horizontal:23,vertical: 14 ),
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
                                                  Text_Widget(
                                                    text: "Quantity",
                                                    fontSize:font12,
                                                    fontweight: wt500,

                                                  ),
                                                  SizedBox(width: width/22),
                                                  InkWell(
                                                    onTap: value.decrementBottleProductGuest,
                                                    child: CircleAvatar(
                                                      maxRadius: 12,
                                                      backgroundColor: blue8ED0,
                                                      child: const Icon(Icons.remove, color: Colors.white),
                                                    ),
                                                  ),
                                                   SizedBox(width:width/41),
                                                  Text_Widget(text:
                                                    value.quantity.toString(),
                                                      fontSize: font16,
                                                     fontweight: wt500,

                                                  ),
                                                  SizedBox(width:width/41),
                                                  InkWell(
                                                    onTap: value.incrementBottleProductGuest,
                                                    child: CircleAvatar(
                                                      maxRadius: 12,
                                                      backgroundColor: blue8ED0,
                                                      child: const Icon(Icons.add, color: Colors.white),
                                                    ),
                                                  ),
                                                ],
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
                          const SizedBox(height: 10),
                          Text_Widget(
                            text: "Stay hydrated with our premium water sale! Choose from a "
                                "variety of bottled water options, from crisp and refreshing spring "
                                "water to purified and electrolyte-enhanced varieties. Perfect for"
                                " everyday hydration, workouts, or stocking up for events. Enjoy"
                                " significant discounts on bulk purchases and exclusive offers on"
                                " our best-selling brands. Quench your thirst with the purest water"
                                " at unbeatable prices. Shop now and keep yourself refreshed and healthy!",
                            fontSize: font12,
                            fontweight: wt400,
                            color: black0000,
                            textAlign: TextAlign.justify,
                          ),
                          sizedBoxHT20,
                          buildBulletItem('Unique Quality Of Mineral'),
                          sizedBoxHT11,
                          buildBulletItem('BPA Free Bottles'),
                          sizedBoxHT11,
                          buildBulletItem('Low Sodium'),
                          sizedBoxHT11,
                          buildBulletItem('Free Home Delivery'),
                          sizedBoxHT29,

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
                        Column(
                          children: [
                            GridView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisExtent: 326,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                              itemCount: BottleName.length,
                              itemBuilder: (context, index) {
                                return StatefulBuilder(builder: (context, setState) {
                                  return Container(
                                    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.1),
                                          spreadRadius: 1,
                                          blurRadius: 4,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT5,
                                        // Image at the top
                                        Container(
                                          height: height / 5.56,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            image: DecorationImage(
                                              image: AssetImage(Bottleimage[index],),
                                              scale: 4,
                                              fit: BoxFit.contain,
                                            ),

                                          ),
                                          child: Align(
                                            alignment: Alignment.topRight,
                                            child: Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: GestureDetector(
                                                onTap: () async {
                                                  // Show GIF Animation
                                                  showDialog(
                                                    context: context,
                                                    barrierDismissible: false,
                                                    builder: (_) {
                                                      return Center(
                                                        child: SizedBox(
                                                          height: 200,
                                                          width: 200,
                                                          child: Image.asset("assets/gif/cartLoading.gif"),
                                                        ),
                                                      );
                                                    },
                                                  );
                                                  // Wait for 2 seconds
                                                  await Future.delayed(Duration(seconds: 3));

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
                                                        offset: Offset(2, 2),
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
                                          padding:  EdgeInsets.all(8.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(text: BottleName[index], fontSize: font14,),
                                              sizedBoxHT4,
                                              Text_Widget(text: BottleCount[index], fontSize: font12,color: grey5454,),
                                              sizedBoxHT4,
                                              // Price, MRP, and Offer
                                              sizedBoxHT4,
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  SizedBox(child: Row(
                                                    children: [
                                                      Text_Widget(text: BottlePrice[index], fontSize: font14,fontweight: wt500,),
                                                      sizedBoxWT3,
                                                      Text(
                                                        BottleMrp[index],
                                                        style: GoogleFonts.poppins(textStyle: TextStyle(color: grey9B9B,fontSize: 10,
                                                            decoration: TextDecoration.lineThrough)),
                                                      )
                                                    ],
                                                  )),
                                                  Expanded(
                                                    child: Text_Widget(text:BottleOffer[index], fontSize: font14,color:greenC759 ,
                                                    textOverflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              // "Buy Now" Button
                                              sizedBoxHT8,
                                              Center(
                                                child: SizedBox(
                                                  width: double.infinity,
                                                  child: OutlinedButton(
                                                    onPressed: () {
                                                           callNext(PaymentpageGuestApp(), context);
                                                    },
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Colors.white,
                                                      side: BorderSide(color: Colors.grey.withOpacity(0.20)),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(28),
                                                      ),
                                                    ),
                                                    child: Text(
                                                      "Buy Now",
                                                      style: GoogleFonts.poppins(
                                                        fontSize: width / 30.45,
                                                        fontWeight: wt600,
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
                                });
                              },
                            ),
                            sizedBoxHT65,
                          ],
                        ),


                        ],
                      ),
                    ),
                  ),


                  // Fixed "Go to Cart" and "Buy Now" Buttons
                  Positioned(
                    bottom: 20,
                    left: 16,
                    right: 16,
                    child:
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Adjust spacing between the containers
                      children: [
                        // Go to Cart Container
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              // Show the dialog with the GIF
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (_) {
                                  return Center(
                                    child: Image.asset("assets/gif/cartLoading.gif"),
                                  );
                                },
                              );


                              Future.delayed(Duration(seconds: 3), () {
                                Navigator.of(context).pop();
                              });
                            },
                            child: Container(
                              height:50,

                              padding: const EdgeInsets.symmetric(horizontal: 30), // Padding inside the container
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
                                child: Text_Widget( // Assuming Text_Widget exists and works properly
                                  text: 'Add to Cart',
                                  color: blue3F9D, // Blue text color
                                  fontSize: 14,
                                  fontweight: wt600,
                                  textOverflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ),
                        ),
                        //
                        // Buy Now Container
                        sizedBoxWT16,
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              callNext(PaymentpageGuestApp(), context);
                            },
                            child: Container(
                              height:50,

                              decoration: BoxDecoration(
                                color: blue2C3F, // Blue background
                                borderRadius: BorderRadius.circular(50), // Rounded corners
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


class CustomCarousel extends StatefulWidget {
  const CustomCarousel({Key? key}) : super(key: key);

  @override
  State<CustomCarousel> createState() => _CustomCarouselState();
}

class _CustomCarouselState extends State<CustomCarousel> {
  int _currentIndex = 0;
  final List<String> images = [
    'assets/images/1_5ltr[1] (1).png',
    'assets/images/1_5ltr[1] (1).png',
    'assets/images/1_5ltr[1] (1).png',

  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: height/3,
            viewportFraction: 1.0,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
          items: images.map((image) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      // color: const Color(0xFFE6F4F7),
                      color: Colors.transparent
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(image, fit: BoxFit.fill,scale: 2,),
                    ],
                  ),
                );
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        // Updated carousel indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: images.asMap().entries.map((entry) {
            final bool isSelected = _currentIndex == entry.key;
            return Container(
              width:  8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.0),
                color: isSelected
                    ? const Color(0xFF2F3897)
                    : Colors.grey.shade300,
              ),
              // duration: const Duration(milliseconds: 300), // Smooth transition
              // curve: Curves.easeInOut,
            );
          }).toList(),
        ),
      ],
    );
  }
}

Widget buildBulletItem(String text) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        margin: EdgeInsets.only(top: 6),
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: blue3F9D,
          shape: BoxShape.circle,
        ),
      ),
      SizedBox(width: 10),
        Expanded(  child: Text_Widget(text:
          text,
          fontSize: font13,
            fontweight: wt300,
            color: black0000,
         textAlign: TextAlign.justify,
  ),
  ),
    ],
  );
}
