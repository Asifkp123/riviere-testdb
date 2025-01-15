import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/FiveGallonBottle/Five%20GallonBottle%20Page.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/Home%20Screen/bestOfferLC.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/Home%20Screen/views/notification%20screen%20in%20logined%20Screen/notificationScreenSubsc_CA.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/Home%20Screen/views/smallBottleLogined/smallBottleScreen.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../GuestCustomer/Views/Home Screen/View/Accessories/Accessories Page.dart';
import '../../../GuestCustomer/Views/Home Screen/View/Coupon/CouponPage.dart';
import '../../../GuestCustomer/Views/Home Screen/View/Widget/CustomerSupport Container Widget.dart';
import '../LoginCustomerController/LogInController.dart';
import 'AccessoriesPageLogIn/accessoriesPageLogInApp.dart';
import 'ChatWithUs.dart';
import 'CouponPage/CouponPageLogInApp.dart';
import 'FiveGallonBottlePageLogInApp/FiveGallonBottleLogInApp.dart';
import 'Widget/LocationSelectionWidgetLogInApp.dart';
import 'Widget/Phone OrderContainer.dart';
import 'Widget/carousalForLoginCustomer.dart';
import 'Widget/lastListLoginApp.dart';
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
    CouponPageLogInApp(),
    FiveGallonBottlePageLogInApp(),
    AccessoriesPageLogInApp(),
    // FiveGallonBottlePage(),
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
                    InkWell(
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
                            builder: (context) =>  LocationSelectionWidgetLogInApp(),
                          );
                      },
                      child: Image.asset(
                        "assets/icons/locationIconForLoginCustomer.png",
                        scale: 4,
                      ),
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
                InkWell(
                  onTap: () {
                    callNext(chatWithUsScreen(), context);
                  },
                  child:  Image.asset(
                    "assets/gif/chatGif.gif",
                    width: 70,
                    height: 70,
                  ),
                ),
                SizedBox(width: 10.67),
                InkWell(
                  onTap:(){
                    callNext(NotificationScreenLogined_CA(), context);
                    },
                  child: Image.asset(
                    "assets/images/notification.png",
                    scale: 3,
                  ),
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
                  SearchBarWidgetForLogInApp(context),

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
                                  fontSize: width/37.50,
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
                              image: AssetImage('assets/gif/infrom.gif'),scale:6 ,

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
                          //First Container
                          logValue.number != 0?
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              height: 340,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                image: DecorationImage(
                                  image: AssetImage("assets/countContainer.png"),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withOpacity(0.4),
                                    ],
                                  ),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      top: 134,
                                      left: 0,
                                      right: 0,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Opacity(
                                          opacity: 0.3,
                                          child: SizedBox(
                                            width: double.infinity,
                                            height: 130,
                                            child: Image.asset(
                                              "assets/gif/homeWatterFlow.gif",
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),

                                    // Content Layer
                                    Positioned.fill(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center, // Vertically center the column
                                        crossAxisAlignment: CrossAxisAlignment.center, // Horizontally center the column
                                        children: [
                                          // Top Arabic Text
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

                                          // Middle Text
                                          Text(
                                            'bottles left in\nyour plan!',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontSize: 24,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                          sizedBoxHT10,

                                          Text(
                                            logValue.number.toString(),
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontSize: 90,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),

                                          // Button
                                          ElevatedButton(
                                            onPressed: () {
                                              callNext(CouponPageLogInApp(), context);
                                            },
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
                                                fontSize: 12,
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
                          )
                          ://Second Container
                          Container(
                            height: 340,
                            padding: EdgeInsets.symmetric(horizontal: width / 19.56, vertical: 12),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(33),
                                color: Colors.white,
                                border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.20),width: 1)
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
                                        fontSize: 12,
                                      ),
                                    ),

                                  ],
                                ),
                                sizedBoxHT25,
                                ElevatedButton(
                                  onPressed: () {
                                    callNext(CouponPage(), context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: blue4E9E,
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
                                      fontSize: 11,
                                      color: Colors.white,
                                      fontWeight: wt700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),


                          SizedBox(width: 7,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(width: width / 34.56),
                              dynamicContainerWidget(
                                imagePath: "assets/Coupons For Grid.png",
                                text: 'Coupons',
                                height: 164,
                                width: width / 2.90,
                                scale: 3.20,
                                onTap: () {
                                  callNext(CouponPage(), context);
                                },
                              ),
                              sizedBoxHT17,
                              dynamicContainerWidget(
                                imagePath: "assets/galonBottle For Grid.png",
                                text: 'Five Gallon Bottle',
                                height: 156,
                                width: width / 2.90,
                                scale: 4.60,
                                onTap: () {
                                  callNext(FiveGallonBottlePageGuestApp(), context);
                                },
                              ),
                            ],
                          )
                        ],
                      ),
                      sizedBoxHT10,
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          dynamicContainerWidget(
                            imagePath: "assets/accessForGrid.png",
                            text: 'Accessories',
                            height: 135,
                            width: width / 2.30,scale:  4.30,
                            onTap: () {
                              callNext(AccessoriesPage(), context);
                            },
                          ),
                          dynamicContainerWidget(
                            imagePath: "assets/small bottles For Grid.png",
                            text: 'Small Bottles',
                            height: 135,
                            width: width / 2.30,scale: 4.30,
                            onTap: () {
                               callNext(SmallBottleScreenLoginedCA(), context);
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
                            return InkWell(
                              onTap: () {
                                callNext(BestOfferLC(), context);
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
                                          SizedBox(height: 30),
                                          Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 12),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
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
                                                    borderRadius: BorderRadius.circular(34),
                                                    color: Colors.red.withOpacity(0.15),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      "Add-Ons",
                                                      style: GoogleFonts.poppins(
                                                        fontSize: 12,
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
                                      top: 44,
                                      child: Image.asset(
                                        "assets/bottleGroup.png",
                                        width: 240,
                                        height: 240,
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
                  LastListLogInApp(),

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



              ],
              ),
            ),
          ),
        );
      }
    );
  }
}

Widget SearchBarWidgetForLogInApp(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;
  return Container(
    height: height/16.10,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 8,
          offset: Offset(4, 4),
        ),
      ],
    ),
    child: TextField(
      decoration: InputDecoration(
        hintText: 'Search ',
        hintStyle: GoogleFonts.roboto(
            fontWeight: wt400,
            color: grey9B9B,
            fontSize: font14
        ),
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 24,
              width: 1,
              color: grey9B9B.withOpacity(0.45),
            ),
            Padding(
              padding: EdgeInsets.only(right: 10, left: 10),
              child: Image.asset('assets/SearchIcon.png', scale: 1),
            ),
          ],
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16),
      ),
    ),
  );
}