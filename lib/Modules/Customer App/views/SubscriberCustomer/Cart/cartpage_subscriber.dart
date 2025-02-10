import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/PaymentPage/PaymentPageSubApp.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class CartpageSubscriber extends StatelessWidget {
  CartpageSubscriber({super.key});

  final List<String> demoImage = [
    'assets/bottle_Img.png',
    'assets/petBottles/2bottles.png',
  ];

  final List<String> head = [
    '5 Gallon Bottles',
    'Riviere 1.5 Ltr x 12 Psc',
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteFFFF,
        appBar: AppBar(
          title: Text_Widget(
              text: "My Cart", fontSize: 18, fontweight: FontWeight.w500),
          centerTitle: true,
          backgroundColor: const Color(0xFFF9F9F9),
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              back(context);
            },
            icon: Icon(
              Icons.arrow_back_ios,
              size: 18,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Consumer<SubscriberProvider>(builder: (context, val, child) {
            return Column(
              children: [
                Container(
                  width: width,
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  decoration: BoxDecoration(
                      color: blueDBF3, borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 15,
                              ),
                              SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: "Delivery to",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.edit_outlined,
                                size: 15,
                              ),
                              SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: "Edit",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                            ],
                          ),
                        ],
                      ),
                      sizedBoxHT8,
                      Text_Widget(
                        text: "Shabiya",
                        fontSize: 16,
                        fontweight: FontWeight.w400,
                        color: black1111,
                      ),
                      sizedBoxHT8,
                      Text_Widget(
                        text:
                            "Mohamed Bin Zayed City,62968,Shabiya, 26, Abu dhabi",
                        fontSize: 10,
                        fontweight: FontWeight.w300,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
                sizedBoxHT8,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(
                      Icons.add_to_photos_outlined,
                      color: blue008E,
                      size: 15,
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text_Widget(
                      text: "Add more to cart",
                      fontSize: 10,
                      fontweight: FontWeight.w400,
                      color: blue008E,
                    ),
                  ],
                ),
                sizedBoxHT15,
                ListView.builder(
                    itemCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (BuildContext context, int index) {
                      return Stack(
                        children: [
                          Container(
                            width: width,
                            padding: EdgeInsets.symmetric(
                                horizontal: 15, vertical: 15),
                            margin: EdgeInsets.only(bottom: 10),
                            decoration: BoxDecoration(
                              color: Colors
                                  .white, // Background color of the container
                              boxShadow: [
                                BoxShadow(
                                  color: Color(
                                      0x0F000000), // Equivalent to #0000000F (6% opacity black)
                                  blurRadius:
                                      10.0, // Matches the 10px blur in CSS
                                  spreadRadius:
                                      0.2, // Matches the 0.2px spread in CSS
                                  offset: Offset(0,
                                      0), // Matches the x (0px) and y (0px) offsets
                                ),
                              ],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            // color: whiteFFFF,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 66,
                                      height: 66,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(
                                        image: AssetImage(demoImage[index]),
                                      )),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: head[index],
                                                fontSize: 14,
                                                fontweight: FontWeight.w500,
                                                color: black1111,
                                              ),
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                    text: "13 AED",
                                                    fontSize: 14,
                                                    fontweight: FontWeight.w500,
                                                    color: black1111,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT5,
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    "7 AED",
                                                    style: GoogleFonts.poppins(
                                                      decoration: TextDecoration
                                                          .lineThrough,
                                                      decorationColor: grey9B9B,
                                                      fontWeight: wt400,
                                                      fontSize: 12,
                                                      color: grey9B9B,
                                                    ),
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: "10% off",
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w400,
                                                    color: orangeD64700,
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () => val
                                                        .decrementCount(index),
                                                    child: Container(
                                                      height: 24,
                                                      width: 24,
                                                      decoration:
                                                          const BoxDecoration(
                                                        color: blue008E,
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Icon(
                                                        CupertinoIcons.minus,
                                                        color: whiteFFFF,
                                                        size: 15,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT10,
                                                  Text_Widget(
                                                    text: val.counts[index]
                                                        .toString(),
                                                    fontSize: 16,
                                                    fontweight: wt500,
                                                    color: black1111,
                                                  ),
                                                  sizedBoxWT10,
                                                  GestureDetector(
                                                    onTap: () => val
                                                        .incrementCount(index),
                                                    child: Container(
                                                      height: 24,
                                                      width: 24,
                                                      decoration:
                                                          const BoxDecoration(
                                                        color: blue008E,
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Icon(
                                                        CupertinoIcons.add,
                                                        color: whiteFFFF,
                                                        size: 15,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT5,
                                          Text_Widget(
                                            text: "6.5 AED",
                                            fontSize: 12,
                                            fontweight: FontWeight.w300,
                                            color: grey9B9B,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                              right: -2,
                              top: -10,
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors
                                      .white, // Background color of the container
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(
                                          0x1A000000), // Equivalent to #0000001A (10% opacity black)
                                      blurRadius:
                                          4.0, // Matches the 4px blur in CSS
                                      spreadRadius:
                                          0.0, // Matches the 0px spread in CSS
                                      offset: Offset(0,
                                          4), // Matches the x (0px) and y (4px) offsets
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  "assets/icons/delete.png",
                                  scale: 4,
                                ),
                              )),
                        ],
                      );
                    }),
              ],
            );
          }),
        ),
        bottomSheet: Container(
          width: width / 1.1,
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          decoration: BoxDecoration(
              color: Colors.white, // Background color of the container
              boxShadow: [
                BoxShadow(
                  color: Color(0x0F000000), // Equivalent to #0000000F
                  blurRadius: 10.0, // Similar to the blur radius in CSS
                  spreadRadius: 0.2, // Similar to the spread radius in CSS
                  offset: Offset(0, 0), // Horizontal and vertical offset
                ),
              ],
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(22),
                topLeft: Radius.circular(22),
              )),
          child: Consumer<SubscriberProvider>(builder: (context, val, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                val.isExpanded == true
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "2 Items in your cart",
                            fontSize: 12,
                            fontweight: FontWeight.w400,
                            color: grey9B9B,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: "Payment details",
                            fontSize: 17,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
                          sizedBoxHT8,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Price",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              Text_Widget(
                                text: "24.5 AED",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                            ],
                          ),
                          sizedBoxHT8,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Discount",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              Text_Widget(
                                text: "- 1.5 AED",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: green35CB,
                              ),
                            ],
                          ),
                          sizedBoxHT8,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Delivery charge",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              Text_Widget(
                                text: "Free",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: green35CB,
                              ),
                            ],
                          ),
                          sizedBoxHT8,
                          Divider(
                            color: grey9B9B.withOpacity(0.5),
                          ),
                          sizedBoxHT8,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Total amount",
                                fontSize: 17,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                              Text_Widget(
                                text: "23 AED",
                                fontSize: 17,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                            ],
                          ),
                          sizedBoxHT15,
                        ],
                      )
                    : SizedBox(),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                                onTap: () {
                                  val.toggle();
                                },
                                child: val.isExpanded == true
                                    ? Icon(Icons.keyboard_arrow_up)
                                    : Icon(Icons.keyboard_arrow_down)),
                            Text_Widget(
                              text: "2 Items ",
                              fontSize: 11,
                              fontweight: FontWeight.w400,
                              color: grey9B9B,
                            ),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Total : ",
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      color: black1111,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "23 AED",
                                    style: GoogleFonts.poppins(
                                      fontSize: 17,
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () {
                            callNext(PaymentPageSubApp(), context);
                          },
                          child: Container(
                            width: width / 2,
                            padding: EdgeInsets.symmetric(vertical: 15),
                            decoration: BoxDecoration(
                                color: blue2C3F,
                                borderRadius: BorderRadius.circular(20)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: "Place order",
                                  fontSize: 16,
                                  fontweight: FontWeight.w600,
                                  color: whiteFFFF,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
