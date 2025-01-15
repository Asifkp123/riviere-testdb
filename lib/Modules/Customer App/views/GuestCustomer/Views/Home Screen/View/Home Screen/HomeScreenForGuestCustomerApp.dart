import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/FiveGallonBottle/Five%20GallonBottle%20Page.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../GuestModule/chatWithUs.dart';
import '../Accessories/Accessories Page.dart';
import '../Coupon/CouponPage.dart';
import '../bestOfferScreen.dart';
import '../notificationScreen/notificationScreen_CA.dart';
import '../smallBottle/smallBottleScreen.dart';
import 'HomeScreenForGuestCustomerApp.dart';
import '../Widget/Carousal Builder.dart';
import '../Widget/CustomerSupport Container Widget.dart';
import '../Widget/LastList Widget.dart';
import '../Widget/LocationSelection Widget.dart';
import '../Widget/Search Bar Widget.dart';

class HomeScreenForGuestCustomerApp extends StatelessWidget {
  List<String> imageForGrid = [
    "assets/Coupons For Grid.png",
    "assets/galonBottle For Grid.png",
    "assets/accessForGrid.png",
    "assets/small bottles For Grid.png",
  ];

  List<String> gridNames = [
    "Coupons",
    "Five Gallon Bottle",
    "Accessories",
    "Small Bottles",
  ];

  List<String> downNmae = [
    "item",
    "item",
    "item",
    "item",
  ];
  List<String> lastImage = [
    "assets/hot_and_cool_dispenser[1].png",
    "assets/hot_and_cool_dispenser[1].png",
    "assets/hot_and_cool_dispenser[1].png",
  ];
  List<String> lastListNmaes = [
    "Hot & Cool Dispenser",
    "Hot & Cool Dispenser",
    "Hot & Cool Dispenser",
  ];
  List<String> comListNmae = [
    "Fueling the Passion",
    "Fueling the Passion",
  ];
  List<String> comListSub = [
    "Fueling the Passion",
    "Fueling the Passion",
  ];
  List<String> comListImage = [
    "assets/icons/watterboyImage.png",
    "assets/icons/watterboyImage.png",
  ];
  List<String> lastListSubTexts = [
    "very kick, every goal, every triumph begins with hydration\n"
        "Stay on top of your game by staying hydrated\n"
        "One sip at a time, conquer the field!",
    "very kick, every goal, every triumph begins with hydration\n"
        "Stay on top of your game by staying hydrated\n"
        "One sip at a time, conquer the field!",
  ];
  final List<Widget> pages = [
    CouponPage(),
    FiveGallonBottlePageGuestApp(),
    AccessoriesPage(),
    SmallBottleScreen(),
  ];

  HomeScreenForGuestCustomerApp({super.key});
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text_Widget(
                  text: "Abu Dhabi",
                  fontSize: font16,
                  fontweight: wt600,
                ),
                Text_Widget(
                  text: "Shabiya",
                  fontSize: font12,
                  fontweight: wt400,
                  color: grey5454,
                ),
              ],
            ),
            SizedBox(
              width: width / 45.67,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 13),
              child: InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                      builder: (context) => LocationSelectionWidget(),
                    );
                  },
                  child: Image.asset(
                    "assets/images/dropdownArow.png",
                    scale: 2,
                  )),
            ),
            Spacer(),
            InkWell(
                onTap: () {
                  callNext(chatWithUs(), context);
                },
                child:  Image.asset(
                  "assets/gif/chatGif.gif",
                  width: 70,
                  height: 70,
                ),),
            SizedBox(
              width: 10.67,
            ),
            InkWell(
                onTap: () {
                  callNext(NotificationScreenCA(), context);
                },
                child: Image.asset(
                  "assets/images/notification.png",
                  scale: 3,
                )),
          ],
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Search bar
              SearchBarWidgetForCustomerApp(context),

              // First Carousal......
              SizedBox(
                height: height / 44.78,
              ),
              CustomCarousel(),

              // Gride View
              SizedBox(
                height: height / 44.78,
              ),
              Padding(
                padding: const EdgeInsets.all(3.0),
                child: Container(
                  height: height / 2.77,
                  color: Colors.transparent,
                  // width: width,
                  child: GridView.builder(
                    physics: ScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8.0,
                        mainAxisSpacing: 18.0,
                        childAspectRatio: 1.30),
                    itemCount: imageForGrid.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          callNext(pages[index], context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: grey5A5A, width: 0.10),
                            borderRadius: BorderRadius.circular(33),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    Colors.blue.withOpacity(0.2), // Blue shadow
                                offset: Offset(0, 4),
                                blurRadius: 10,
                                spreadRadius: -4,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Image.asset(
                                imageForGrid[index],
                                fit: BoxFit.scaleDown,
                                scale: index == 1 ? 4 : 3.78,
                              ),
                              Text(
                                gridNames[index],
                                style: GoogleFonts.balooChettan2(
                                    fontSize: width / 24.56,
                                    color: blue3F9D,
                                    fontWeight: wt900),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              //Divider
              Center(
                child: SizedBox(
                  width: width / 1.11,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(right: 10),
                          height: 1,
                          color: Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                      Text_Widget(
                        text: 'Coupons',
                        fontSize: font14,
                        fontweight: wt500,
                        color: black5454,
                      ),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(left: 10),
                          height: 1,
                          color: Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: height / 56.78,
              ),
              Stack(
                children: [
                  Container(
                    height: height / 2.10,
                    color: Colors.transparent,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: List.generate(downNmae.length, (subIndex) {
                        return InkWell(
                          onTap: () {
                            callNext(BestofferScreen(), context);
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 8),
                            width: width / 1.55,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Main Card Container
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(28),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Gradient Container
                                      Container(
                                        width: width / 1.50,
                                        height: height / 3.50,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xFFE0F7FA),
                                              Colors.blue.withOpacity(0.44),
                                            ],
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(28),
                                            topRight: Radius.circular(28),
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.only(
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
                                      SizedBox(height: 40),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 12),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Buy 60 Five Gallon Bottle",
                                              style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            SizedBox(height: height / 130.78),
                                            Container(
                                              width: width / 5.68,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(34),
                                                color: Colors.red
                                                    .withOpacity(0.15),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Add-Ons",
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 12,
                                                    color: Color(0xffD64700)
                                                        .withOpacity(1),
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
                                            SizedBox(height: 2),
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
                                // Overlapping Bottle Group Image
                                Positioned(
                                  top: height / 17.2,
                                  child: Image.asset(
                                    "assets/bottleGroup.png",
                                    scale: 6.5,
                                  ),
                                ),
                                // Positioned Price Text
                                Positioned(
                                  left: width / 2.56,
                                  bottom: height / 2.40,
                                  child: Text(
                                    "420 AED",
                                    style: GoogleFonts.balooChettan2(
                                      color: Colors.white,
                                      fontSize: font22,
                                      fontWeight: wt800,
                                    ),
                                  ),
                                ),
                                // Add the GIF Positioned on the left
                                Positioned(
                                  left: width / 44.56,
                                  bottom: height / 2.80,
                                  child: Image.asset(
                                    "assets/gif/offer.gif",
                                    width: 120,
                                    height: 120,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),

              //CustommerSupport Container
              SizedBox(
                height: height / 58.87,
              ),
              CustomerSupportContainer(),

              //last List....
              SizedBox(
                height: height / 23.87,
              ),
              LastList(),

              SizedBox(
                height: height / 23.87,
              ),
              Center(
                child: SizedBox(
                  width: width / 1.11,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(right: 10),
                          height: 1,
                          color: Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                      Text_Widget(
                        text: 'Why Us?',
                        fontSize: font14,
                        fontweight: wt500,
                        color: black5454,
                      ),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(left: 10),
                          height: 1,
                          color: Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(
                height: height / 23.87,
              ),
              Container(
                height: height / 2.99,
                color: Colors.transparent,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: comListNmae.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 8.0),
                      width: width / 1.10,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(comListImage[index]),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            bottom: height / 19.56,
                            left: width / 20.45,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Main Text
                                Text(
                                  comListNmae[index],
                                  style: GoogleFonts.poppins(
                                    color: blue3F9D,
                                    fontSize: font24,
                                    fontWeight: wt900,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                                SizedBox(height: 8.0),
                                // Bottom Text
                                Text(
                                  lastListSubTexts[index],
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontSize: width / 33.45,
                                    fontWeight: wt300,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
