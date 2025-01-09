import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/FiveGallonBottle/Five%20GallonBottle%20Page.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../GuestCustomer/Views/Home Screen/View/Accessories/Accessories Page.dart';
import '../../../GuestCustomer/Views/Home Screen/View/Coupon/CouponPage.dart';
import '../../../GuestCustomer/Views/Home Screen/View/Widget/Carousal Builder.dart';
import '../../../GuestCustomer/Views/Home Screen/View/Widget/CustomerSupport Container Widget.dart';
import '../../../GuestCustomer/Views/Home Screen/View/Widget/LastList Widget.dart';
import '../../../GuestCustomer/Views/Home Screen/View/Widget/LocationSelection Widget.dart';
import '../../../GuestCustomer/Views/Home Screen/View/Widget/Search Bar Widget.dart';
import '../LoginCustomerController/LogInController.dart';
import 'Widget/Phone OrderContainer.dart';
import 'Widget/carousalForLoginCustomer.dart';
import 'Widget/left 2 Container.dart';

class HomeScreenForLoginCustomerApp extends StatelessWidget {

  final LogInController logValue = LogInController();

  List<String> imageForGrid=[
    "assets/Coupons For Grid.png",
    "assets/galonBottle For Grid.png",
    "assets/accessForGrid.png",
    "assets/small bottles For Grid.png",
  ];

  List<String>gridNames=[
    "Coupons",
    "Five Gallon Bottle",
    "Accessories",
    "Small Bottles",
  ];

  List<String>downNmae=[
    "item",  "item",  "item",  "item",
  ];
  List<String> lastImage=[
    "assets/hot_and_cool_dispenser[1].png",
    "assets/hot_and_cool_dispenser[1].png",
    "assets/hot_and_cool_dispenser[1].png",

  ];
  List<String>lastListNmaes=[
    "Hot & Cool Dispenser",
    "Hot & Cool Dispenser",
    "Hot & Cool Dispenser",
  ];
  List<String>comListNmae=[
    "Fueling the Passion",
    "Fueling the Passion",
  ];
  List<String>comListSub=[
    "Fueling the Passion",
    "Fueling the Passion",
  ];
  List<String>comListImage=[
    "assets/icons/watterboyImage.png",
    "assets/icons/watterboyImage.png",
  ];
  List<String>lastListSubTexts=[
    "very kick, every goal, every triumph begins with hydration\n"
        "Stay on top of your game by staying hydrated\n"
        "One sip at a time, conquer the field!",
    "very kick, every goal, every triumph begins with hydration\n"
        "Stay on top of your game by staying hydrated\n"
        "One sip at a time, conquer the field!",
  ];
  final List<Widget> pages = [
    CouponPage(),
    FiveGallonBottlePage(),
    AccessoriesPage(),
    FiveGallonBottlePage(),
  ];


  HomeScreenForLoginCustomerApp({super.key});
  @override

  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Consumer<LogInController>(
      builder: (context,value,child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: Row(
              children: [
                Row(
                  children: [
                    Image.asset(
                      "assets/icons/locationIconForLoginCustomer.png",
                      scale: 4,
                    ),
                    SizedBox(width: width/45.67),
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
                  ],
                ),
                Spacer(),
                Image.asset(
                  "assets/icons/chat For Customer Home.png",
                  scale: 4,
                ),
                SizedBox(width: 10.67),
                Image.asset(
                  "assets/images/notification.png",
                  scale: 3,
                ),
              ],
            ),
            elevation: 0,
          ),

          body: SingleChildScrollView(
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: width/38.45),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Search bar
                  SearchBarWidgetForCustomerApp(context),

                  // First Carousal......
                  SizedBox(height: height/44.78,),
                  CustomCarouselLoginCustomer(),

                  //Divider
                  SizedBox(height: height/44.78,),
                  Center(
                    child: SizedBox(
                      width: width / 1.11,
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              margin:  EdgeInsets.only(right: 10),
                              height: 1,
                              color: Color(0xffEDEDED).withOpacity(1),
                            ),
                          ),
                          Text_Widget(
                            text: 'Next Service Day',
                            fontSize: font14,
                            fontweight: wt500,
                            color: black5454,
                          ),
                          Expanded(
                            child: Container(
                              margin:  EdgeInsets.only(left: 10),
                              height: 1,
                              color: Color(0xffEDEDED).withOpacity(1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // SizedBox(height: height/44.78,),
                  // hai asif Container
                  Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.only(top: 20),
                        color: Colors.transparent,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: width/20.56, vertical: 12),
                          decoration: BoxDecoration(
                            color: Color(0xffFFF9E9).withOpacity(1),
                            borderRadius: BorderRadius.circular(23),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Hi Asif Saheer KP,",
                                fontSize: 22,
                                fontweight: wt600,
                                color: Color(0xffEBA500).withOpacity(1),
                              ),
                              Text_Widget(
                                text: "Your order successfully placed.Our sales representative"
                                    "\nwill contact you soon.   After the back end team verification,"
                                    "\nthe  delivery day & route as well as sales man  contact "
                                    "details will be shown.",
                                fontSize: 12,
                                fontweight: wt500,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: height/10.67,
                        right: 0,
                        child: Container(
                          height: width / 7,
                          width: width / 7,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/icons/infoIcon.png'),scale:5 ,

                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  //bottle left Container
                  sizedBoxHT20,
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 340,
                            padding: EdgeInsets.symmetric(horizontal: width / 12.56, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage("assets/bottleleft.png"),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      'ريفيير',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                        fontSize: width / 29.56,
                                        fontWeight: FontWeight.w900,
                                        height: 1.1,
                                      ),
                                    ),
                                    sizedBoxHT10,
                                    Text(
                                      'bottles left in\nyour plan!',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 30,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    SizedBox(height: 50),
                                    // Timer Text
                                    StreamBuilder<int>(
                                      stream: value.timerStream,
                                      builder: (context, snapshot) {
                                        if (snapshot.hasData) {
                                          if (snapshot.data == 23) {
                                            return Container(
                                              height: 340,
                                              padding: EdgeInsets.symmetric(horizontal: width / 19.56, vertical: 12),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(33),
                                                color: Colors.white,
                                                border: Border.all(color: CupertinoColors.inactiveGray, width: 2),
                                              ),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Column(
                                                    children: [
                                                      sizedBoxHT10,
                                                      Image.asset(
                                                        "assets/icons/rivieraIcon.png", scale: 4,
                                                      ),
                                                      sizedBoxHT10,
                                                      Image.asset(
                                                        "assets/gif/couponEnd.gif",
                                                        height: 100,
                                                        width: 100,
                                                        fit: BoxFit.contain,
                                                      ),
                                                      Text(
                                                        "Coupon Expired",
                                                        style: TextStyle(
                                                          color: Colors.red,
                                                          fontSize: 18,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),
                                                      sizedBoxHT10,
                                                      Text(
                                                        "Your current coupons have expired.\nTap the 'Refill Coupon' button to add \na new one.",
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  sizedBoxHT25,
                                                  ElevatedButton(
                                                    onPressed: () {},
                                                    style: ElevatedButton.styleFrom(
                                                      backgroundColor: blue3F9D,
                                                      padding: EdgeInsets.symmetric(
                                                        horizontal: width * 0.10,
                                                        vertical: width * 0.02,
                                                      ),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(width * 0.05),
                                                      ),
                                                    ),
                                                    child: Text(
                                                      'Refill Coupon',
                                                      style: GoogleFonts.poppins(
                                                        fontSize: width / 25.56,
                                                        color: Colors.black,
                                                        fontWeight: wt700,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          }
                                          return Text(
                                            '${snapshot.data}',
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontSize: width / 4.30,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          );
                                        }
                                        return Text(
                                          '23',
                                          style: GoogleFonts.poppins(
                                            color: Colors.white,
                                            fontSize: width / 4.30,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xffFEE700).withOpacity(1),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width * 0.10,
                                      vertical: width * 0.02,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(width * 0.05),
                                    ),
                                  ),
                                  child: Text(
                                    'Refill Coupon',
                                    style: GoogleFonts.poppins(
                                      fontSize: width / 25.56,
                                      color: Colors.black,
                                      fontWeight: wt700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(width: width / 34.56),
                              dynamicContainerWidget(
                                imagePath: "assets/Coupons For Grid.png",
                                text: 'Coupons',
                                height: 164,
                                width: width / 3.10,
                                scale: 3.20,
                                onTap: () {
                                  callNext(CouponPage(), context);
                                },
                              ),
                              sizedBoxHT17,
                              dynamicContainerWidget(
                                imagePath: "assets/galonBottle For Grid.png",
                                text: 'Five Gallon Bottle',
                                height: 154,
                                width: width / 3.10,
                                scale: 3.50,
                                onTap: () {
                                  callNext(FiveGallonBottlePage(), context);
                                },
                              ),
                            ],
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        children: [
                          dynamicContainerWidget(
                            imagePath: "assets/accessForGrid.png",
                            text: 'Accessories',
                            height: 135,
                            width: width / 2.15,scale: 3.40,
                            onTap: () {
                              callNext(AccessoriesPage(), context);
                            },
                          ),
                          Spacer(),
                          dynamicContainerWidget(
                            imagePath: "assets/small bottles For Grid.png",
                            text: 'Small Bottles',
                            height: 135,
                            width: width / 2.15,scale: 3.40,
                            onTap: () {
                              // callNext((), context);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),

                  //Coupons Divaider
                  SizedBox(height: height/44.78,),
                  Center(
                    child: SizedBox(
                      width: width / 1.11,
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              margin:  EdgeInsets.only(right: 10),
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
                              margin:  EdgeInsets.only(left: 10),
                              height: 1,
                              color: Color(0xffEDEDED).withOpacity(1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: height/56.78,),
                  Stack(
                    children: [
                      Container(
                        height: height / 2.10,
                        color: Colors.transparent,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: List.generate(downNmae.length, (subIndex) {
                            return Container(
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
                                      crossAxisAlignment: CrossAxisAlignment.start,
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
                                          padding: EdgeInsets.symmetric(horizontal: 12),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Buy 60 Five Gallon Bottle",
                                                style: GoogleFonts.poppins(
                                                  fontSize: width / 25.68,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              SizedBox(height: height / 130.78),
                                              Container(
                                                width: width / 5.68,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(34),
                                                  color: Colors.red.withOpacity(0.15),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    "Add-Ons",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: width / 29.99,
                                                      color: Color(0xffD64700).withOpacity(1),
                                                      fontWeight: wt400,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: height / 130.78),
                                              Text(
                                                "10 FIVE GALLON +",
                                                style: GoogleFonts.poppins(
                                                  fontSize: width / 25.68,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              SizedBox(height: 2),
                                              Text(
                                                "COOLER FREE",
                                                style: GoogleFonts.poppins(
                                                  fontSize: width / 25.68,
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
                                    left: width/44.56,
                                    bottom: height / 2.80,
                                    child: Image.asset(
                                      "assets/gif/offer.gif",
                                      width: 120,
                                      height: 120,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),

                  //CustommerSupport Container
                  SizedBox(height: height/58.87,),
                  CustomerSupportContainer(),


                  //last List....
                  SizedBox(height: height/23.87,),
                  LastList(),

                  //Phone Order Devaider
                  SizedBox(height: height/23.87,),
                  Center(
                    child: SizedBox(
                      width: width / 1.11,
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              margin:  EdgeInsets.only(right: 10),
                              height: 1,
                              color: Color(0xffEDEDED).withOpacity(1),
                            ),
                          ),
                          Text_Widget(
                            text: 'Phone Order',
                            fontSize: font14,
                            fontweight: wt500,
                            color: black5454,
                          ),
                          Expanded(
                            child: Container(
                              margin:  EdgeInsets.only(left: 10),
                              height: 1,
                              color: Color(0xffEDEDED).withOpacity(1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  //PhoneOrder Container
                  SizedBox(height: height/58.87,),
                  PhoneOrderContainer(),



                  //why us Devaider
                  SizedBox(height: height/23.87,),
                  Center(
                    child: SizedBox(
                      width: width / 1.11,
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              margin:  EdgeInsets.only(right: 10),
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
                              margin:  EdgeInsets.only(left: 10),
                              height: 1,
                              color: Color(0xffEDEDED).withOpacity(1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: height/23.87,),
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
                                bottom: height/19.56,
                                left: width/20.45,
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
                  Container(
                    height: 340,
                    padding: EdgeInsets.symmetric(horizontal: width / 19.56, vertical: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(33),
                      color: Colors.white,
                      border: Border.all(color: CupertinoColors.inactiveGray,width: 2)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            sizedBoxHT10,
                            Image.asset(
                              "assets/icons/rivieraIcon.png",scale: 4,
                            ),
                            sizedBoxHT10,
                            Image.asset(
                              "assets/gif/couponEnd.gif",
                              height: 100,
                              width: 100,
                              fit: BoxFit.contain,
                            ),
                            // Timer Text
                            Text(
                              "Coupon Expired",
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            sizedBoxHT10,
                            Text(
                              "Your current coupons have expired.\nTap the 'Refill Coupon' button to add \na new one.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                            ),

                          ],
                        ),
                        sizedBoxHT25,
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: blue3F9D,
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.10,
                              vertical: width * 0.02,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(width * 0.05),
                            ),
                          ),
                          child: Text(
                            'Refill Coupon',
                            style: GoogleFonts.poppins(
                              fontSize: width / 25.56,
                              color: Colors.black,
                              fontWeight: wt700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

              ],
              ),
            ),
          ),
        );
      }
    );
  }
}
