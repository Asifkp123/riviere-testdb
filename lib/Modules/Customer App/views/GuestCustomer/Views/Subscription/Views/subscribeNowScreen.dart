import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/constants/my_functions.dart';

import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../widget/containerWidget.dart';
import '../../BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';
import '../../Home Screen/View/Home Screen/HomeScreenForGuestCustomerApp.dart';
import 'SubCriptionPendingGuestApp.dart';

class SubscribeNowScreen extends StatelessWidget {
  const SubscribeNowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteFFFF,
        appBar: AppBar(
          title: Text_Widget(
              text: "Subscribe Now", fontSize: 18, fontweight: FontWeight.w500),
          centerTitle: true,
          backgroundColor: greyF9F9,
          leading: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: 18,
          ),
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              sizedBoxHT10,
              Container(
                height: height / 3,
                width: 500,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.blue,
                    image: DecorationImage(
                        image: AssetImage(
                          "assets/gallonBlueBackGround.png",
                        ),
                        fit: BoxFit.fill)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sizedBoxHT15,
                      Image.asset(
                        "assets/rivier_new.png",
                        color: Colors.white,
                        scale: 5,
                      ),
                      Text_Widget(
                        text: "5 Gallon Bottles",
                        fontSize: 43,
                        fontweight: FontWeight.w800,
                        color: whiteFFFF,
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "6.5 AED", // The price text
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color:
                                    black1111, // Black color for the actual price
                                fontFamily: GoogleFonts.poppins().fontFamily,
                              ),
                            ),
                            TextSpan(
                              text:
                                  " 7 AED", // The original price (with a line-through)
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color:
                                    whiteFFFF, // White color for crossed-out price
                                decoration: TextDecoration
                                    .lineThrough, // Adds a line through the text
                                fontFamily: GoogleFonts.poppins().fontFamily,
                              ),
                            ),
                            TextSpan(
                              text: "\n10% off", // Discount text
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(
                                    0xffFBFF00), // Yellow color for the discount
                                fontFamily: GoogleFonts.poppins().fontFamily,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT20,
              Container(
                height: height / 4,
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
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: 'Select Delivery Quantity For a Week',
                        fontSize: 14,
                        fontweight: FontWeight.w500,
                        color: black1111,
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Image.asset(
                              'assets/couponbottleWithbackground.png',
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: '5 Gallon Bottles',
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                  color: black1111,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      '7 AED',
                                      style: TextStyle(
                                          fontSize: 12,
                                          decoration:
                                              TextDecoration.lineThrough,
                                          decorationColor: grey9B9B,
                                          fontFamily:
                                              GoogleFonts.poppins().fontFamily,
                                          color: grey9B9B,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    SizedBox(width: 8),
                                    Text_Widget(
                                      text: '10% off',
                                      fontSize: 12,
                                      color: Color(0xffD64700),
                                      fontweight: FontWeight
                                          .w400, // Added fontFamily here
                                    ),
                                    SizedBox(width: 8),
                                  ],
                                ),
                                Text_Widget(
                                  text: '6.5 AED',
                                  fontSize: 12,
                                  fontweight: FontWeight.w300,
                                  color: grey9B9B,
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text_Widget(
                                  text: '13 AED',
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                  color: black1111,
                                  textAlign: TextAlign.right,
                                ),
                                sizedBoxHT10,
                                Consumer<CustomerProvider>(
                                    builder: (context, custController, child) {
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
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
                                      SizedBox(width: 8),
                                      Text(
                                        "${custController.quantityController}",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(width: 8),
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
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      Container(
                        height: 1,
                        width: width,
                        color: Color(0xffE7E7E7),
                      ),
                      SizedBox(height: 16),
                      Text_Widget(
                        text:
                            'You May Charged Additional 20 AED as  a Deposit it will be refunded when u return all Assets and acsesorries back ',
                        fontSize: 10.5,
                      ),
                    ],
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    callNext(SubscriptionPendingPageGuestApp(), context);
                  },
                  child: RoundedBlueButton(
                    width: width,
                    text: "Procced to Checkout",
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
