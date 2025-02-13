import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Profile/orderDetails_customerAppSub.dart';

class MyorderSubscriber extends StatelessWidget {
  const MyorderSubscriber({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final sub = Provider.of<SubscriberProvider>(context);
    final selectedTab = sub.selectedTab;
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
                'My Orders',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Column(
                  children: [
                    Container(
                      height: 50,
                      width: width,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                                color: whiteF3F3,
                                blurRadius: 4,
                                spreadRadius: 1,
                                offset: Offset(0, 0))
                          ]),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: "Search here",
                                border:
                                    UnderlineInputBorder(borderSide: BorderSide.none),
                                disabledBorder:
                                    OutlineInputBorder(borderSide: BorderSide.none),
                                hintStyle: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: font14,
                                        fontWeight: wt400,
                                        color: grey9B9B)),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 25),
                            child: Container(
                              height: 30,
                              width: 1,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                    colors: [
                                      whiteFFFF,
                                      grey9F9F.withOpacity(0.2),
                                      whiteFFFF,
                                    ],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: whiteFFFF,
                                    boxShadow: [
                                      BoxShadow(
                                          color: whiteF3F3,
                                          blurRadius: 4,
                                          spreadRadius: 1,
                                          offset: Offset(0, 0))
                                    ]),
                                child: Center(
                                    child: Image.asset(
                                  'assets/icons/search-02.png',
                                  width: 16,
                                ))),
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT15,
                    Consumer<SubscriberProvider>(builder: (context, val, child) {
                      return HomeTab(
                        onCategorySelected: (category) => val.setSelectedTab(category),
                      );
                    }),
                    SizedBox(
                      height: 5,
                    ),
                    _getContentForSelectedCategory(selectedTab, context),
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

class HomeTab extends StatelessWidget {
  final Function(String) onCategorySelected;
  const HomeTab({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Consumer<SubscriberProvider>(
      builder: (context, provider, child) {
        String selectedCategory = provider.selectedTab;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: whiteFFFF,
          ),
          width: double.infinity,
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  onCategorySelected("All Orders");
                  provider.setSelectedTab("All Orders");
                  provider.setSelectedIndexTab(0);
                },
                child: Container(
                  width: width / 3,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: selectedCategory == "All Orders"
                          ? blue2C3F
                          : whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: selectedCategory == "All Orders"
                              ? Colors.transparent
                              : blue2C3F)),
                  child: Text(
                    "All Orders",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: selectedCategory == "All Orders"
                          ? whiteFFFF
                          : black1111,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  onCategorySelected("Coupons");
                  provider.setSelectedTab("Coupons");
                  provider.setSelectedIndexTab(1);
                },
                child: Container(
                  width: width / 3,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color:
                          selectedCategory == "Coupons" ? blue2C3F : whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: selectedCategory == "Coupons"
                              ? Colors.transparent
                              : blue2C3F)),
                  child: Text(
                    "Coupons",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color:
                          selectedCategory == "Coupons" ? whiteFFFF : black1111,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _getContentForSelectedCategory(String category, BuildContext context) {
  switch (category) {
    case "All Orders":
      return orderTab(context);
    case "Coupons":
      return coupenTab(context);
    default:
      return const Center(child: Text(""));
  }
}

Widget orderTab(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Consumer<CustomerProvider>(builder: (context, val, child) {
      return Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          ListView.builder(
              itemCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: () {
                    ///navigate to the order details
                    // callNext(orderDetails_customerAppSub(), context);
                  },
                  child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 10),
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Color(
                                0x0F000000), // Equivalent to #0000000F (6% opacity black)
                            blurRadius:
                                10.0, // Matches the 10px blur radius in CSS
                            spreadRadius:
                                0.2, // Matches the 0.2px spread radius in CSS
                            offset: Offset(0,
                                0), // Matches the x (0px) and y (0px) offsets
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 66,
                            width: 66,
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                            ),
                            child: Image.asset("assets/bottle_Img.png"),
                          ),
                          sizedBoxWT10,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Five Gallon Bottles",
                                fontSize: 16,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "Delivery on July 01",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                            ],
                          ),
                        ],
                      )),
                );
              }),
        ],
      );
    }),
  );
}

Widget coupenTab(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Consumer<CustomerProvider>(builder: (context, val, child) {
      return Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          ListView.builder(
              itemCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: () {},
                  child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 15),
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      width: width / 1.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Color(
                                0x0F000000), // Equivalent to #0000000F (6% opacity black)
                            blurRadius:
                                10.0, // Matches the 10px blur radius in CSS
                            spreadRadius:
                                0.2, // Matches the 0.2px spread radius in CSS
                            offset: Offset(0,
                                0), // Matches the x (0px) and y (0px) offsets
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 66,
                            width: 66,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: greyF4F5,
                            ),
                            child: Image.asset(
                              "assets/icons/coupon-59 1.png",
                              scale: 4,
                            ),
                          ),
                          sizedBoxWT10,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Buy 60 Five Gallon Bottle....",
                                fontSize: 16,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                text: "Purchased on July 01",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                            ],
                          ),
                        ],
                      )),
                );
              }),
        ],
      );
    }),
  );
}
