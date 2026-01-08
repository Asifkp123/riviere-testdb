//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';
// import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/FiveGallonBottle/Five%20GallonBottle%20Page.dart';
// import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Home/views/bestOfferSC.dart';
// import '../../../../../../../../Constants/myColors.dart';
// import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../../../GuestCustomer/Views/Home Screen/View/Coupon/CouponPage.dart';
// import '../../../../LoginCustomer/Views/Home Screen/Widget/LocationSelectionWidgetLogInApp.dart';
// import '../../chatWithUSub.dart';
// import '../notificationScreen/notificationScreenSubsc_CA.dart';
// import '../smallBottleSubscribed/smallBottleScreen.dart';
// import '../../../../LoginCustomer/Views/Home Screen/Widget/NotificationAnimationLoginApp.dart';
// import 'AccessoriesPageSubApp/AccessoriesPageSubApp.dart';
// import 'CouponPage/CouponPageSubApp.dart';
// import 'FiveGallonBottleSubApp/FiveGallonBottlePageSubApp.dart';
// import 'Widget/CustomCarouselSubAppCustomer.dart';
// import 'Widget/CustomerSupportContainerSubApp.dart';
// import 'Widget/LastListSubApp.dart';
// import 'Widget/LocationSelectionWidgetSubApp.dart';
// import 'Widget/NotificationWidgetSubApp.dart';
// import 'Widget/PhoneOrderContainerSubApp.dart';
// import 'Widget/SearchBarForSubscriberApp.dart';
// import 'Widget/dynamicContainerSubApp.dart';
// import 'Widget/lastDownListSubApp.dart';
//
//
// class HomeScreenForSubscriberApp extends StatelessWidget {
//
//   final SubscriberController subValue = SubscriberController();
//
//   List<String> imageForGrid=[
//     "assets/Coupons For Grid.png",
//     "assets/galonBottle For Grid.png",
//     "assets/accessForGrid.png",
//     "assets/small bottles For Grid.png",
//   ];
//
//   List<String>gridNames=[
//     "Coupons",
//     "Five Gallon Bottle",
//     "Accessories",
//     "Small Bottles",
//   ];
//
//   List<String>downNmae=[
//     "item",  "item",  "item",  "item",
//   ];
//   List<String> lastImage=[
//     "assets/hot_and_cool_dispenser[1].png",
//     "assets/hot_and_cool_dispenser[1].png",
//     "assets/hot_and_cool_dispenser[1].png",
//
//   ];
//   List<String>lastListNmaes=[
//     "Hot & Cool Dispenser",
//     "Hot & Cool Dispenser",
//     "Hot & Cool Dispenser",
//   ];
//   List<String>comListNmae=[
//     "Fueling the Passion",
//     "Fueling the Passion",
//   ];
//   List<String>comListSub=[
//     "Fueling the Passion",
//     "Fueling the Passion",
//   ];
//   List<String>comListImage=[
//     "assets/icons/watterboyImage.png",
//     "assets/icons/watterboyImage.png",
//   ];
//   List<String>lastListSubTexts=[
//     "very kick, every goal, every triumph begins with hydration\n"
//         "Stay on top of your game by staying hydrated\n"
//         "One sip at a time, conquer the field!",
//     "very kick, every goal, every triumph begins with hydration\n"
//         "Stay on top of your game by staying hydrated\n"
//         "One sip at a time, conquer the field!",
//   ];
//   final List<Widget> pages = [
//     CouponPageSubApp(),
//     FiveGallonBottlePageSubApp(),
//     AccessoriesPageSubApp(),
//     SmallBottleScreenSubscribedCA(),
//   ];
//
//
//   HomeScreenForSubscriberApp({super.key});
//   @override
//
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//     return Consumer<SubscriberController>(
//         builder: (context,value,child) {
//           return
//             SafeArea(
//             child: GestureDetector(
//               onTap: () => FocusScope.of(context).unfocus(),
//               child: Scaffold(
//                 backgroundColor: Colors.white,
//                 appBar: AppBar(
//                   automaticallyImplyLeading: false,
//                   backgroundColor: Colors.white,
//                   title: Row(
//                     children: [
//                       Row(
//                         children: [
//                           InkWell(
//                             onTap: () {
//                               showModalBottomSheet(
//                                 context: context,
//                                 isScrollControlled: true,
//                                 shape: const RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.only(
//                                     topLeft: Radius.circular(16),
//                                     topRight: Radius.circular(16),
//                                   ),
//                                 ),
//                                 builder: (context) =>  LocationSelectionWidgetSubApp(),
//                               );
//                             },
//                             child: Image.asset(
//                               "assets/icons/locationIconForLoginCustomer.png",
//                               scale: 4,
//                             ),
//                           ),
//                           SizedBox(width: width/45.67),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               Text_Widget(
//                                 text: "Abu Dhabi",
//                                 fontSize: font16,
//                                 fontweight: wt600,
//                               ),
//                               Text_Widget(
//                                 text: "Shabiya",
//                                 fontSize: font12,
//                                 fontweight: wt400,
//                                 color: grey5454,
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       Spacer(),
//                       InkWell(
//                         onTap: () {
//                           callNext(chatWithUSub(), context);
//                         },
//                         child: Image.asset(
//                           "assets/icons/chat For Customer Home.png",
//                           scale: 4,
//                         ),
//                       ),
//                       InkWell(
//                         onTap: () {
//                           callNext(NotificationScreenSubscribed_CA(), context);
//                         },
//                         child: Image.asset(
//                           "assets/images/notification.png",
//                           scale: 3,
//                         ),
//                       ),
//                     ],
//                   ),
//                   elevation: 0,
//                 ),
//
//                 body: SingleChildScrollView(
//                   child: Padding(
//                     padding:  EdgeInsets.symmetric(horizontal: width/38.45),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         // Search bar
//                         SearchBarWidgetForSubApp(context),
//
//                         // First Carousal......
//                         SizedBox(height: height/44.78,),
//                         CustomCarouselSubApp(),
//
//                         //Divider
//                         SizedBox(height: height/44.78,),
//                         Center(
//                           child: SizedBox(
//                             width: width / 1.11,
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   child: Container(
//                                     margin:  EdgeInsets.only(right: 10),
//                                     height: 1,
//                                     color: Color(0xffEDEDED).withOpacity(1),
//                                   ),
//                                 ),
//                                 Text_Widget(
//                                   text: 'Next Service Day',
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                   color: black5454,
//                                 ),
//                                 Expanded(
//                                   child: Container(
//                                     margin:  EdgeInsets.only(left: 10),
//                                     height: 1,
//                                     color: Color(0xffEDEDED).withOpacity(1),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//
//                         // SizedBox(height: height/44.78,),
//                         // hai asif Container
//                         Stack(
//                           children: [
//                             Container(
//                               padding: EdgeInsets.only(top: 20),
//                               color: Colors.transparent,
//                               child: Container(
//                                 padding: EdgeInsets.symmetric(horizontal: width/20.56, vertical: 12),
//                                 decoration: BoxDecoration(
//                                   color: Color(0xffFFF9E9).withOpacity(1),
//                                   borderRadius: BorderRadius.circular(23),
//                                 ),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     Text_Widget(
//                                       text: "Hi Asif Saheer KP,",
//                                       fontSize: 22,
//                                       fontweight: wt600,
//                                       color: Color(0xffEBA500).withOpacity(1),
//                                     ),
//                                     Text_Widget(
//                                       text: "Your order successfully placed.Our sales representative"
//                                           "\nwill contact you soon.   After the back end team verification,"
//                                           "\nthe  delivery day & route as well as sales man  contact "
//                                           "details will be shown.",
//                                       fontSize: width/37.50,
//                                       fontweight: wt500,
//                                       color: Colors.black,
//                                     ),],),), ),
//                             Positioned(
//                               bottom: height/10.67,
//                               right: 0,
//                               child: Container(
//                                 height: width / 7,
//                                 width: width / 7,
//                                 decoration: BoxDecoration(
//                                   image: DecorationImage(
//                                     image: AssetImage('assets/gif/infrom.gif'),scale:6 ,  ),
//                                 ), ),), ],),
//                         //bottle left Container
//                         sizedBoxHT20,
//                         Column(
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 //First Container
//                                 subValue.numberForSub != 0?
//                                 Expanded(
//                                   child: Container(
//                                     width: double.infinity,
//                                     height: 340,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(25),
//                                       image: DecorationImage(
//                                         image: AssetImage("assets/countContainer.png"),
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(25),
//                                         gradient: LinearGradient(
//                                           begin: Alignment.topCenter,
//                                           end: Alignment.bottomCenter,
//                                           colors: [
//                                             Colors.transparent,
//                                             Colors.black.withOpacity(0.4),
//                                           ],
//                                         ),
//                                       ),
//                                       child: Stack(
//                                         children: [
//                                           Positioned(
//                                             top: 134,
//                                             left: 0,
//                                             right: 0,
//                                             child: ClipRRect(
//                                               borderRadius: BorderRadius.circular(10),
//                                               child: Opacity(
//                                                 opacity: 0.3,
//                                                 child: SizedBox(
//                                                   width: double.infinity,
//                                                   height: 130,
//                                                   child: Image.asset(
//                                                     "assets/gif/homeWatterFlow.gif",
//                                                     fit: BoxFit.cover,
//                                                   ),  ),  ), ),),
//                                           // Content Layer
//                                           Positioned.fill(
//                                             child: Column(
//                                               mainAxisAlignment: MainAxisAlignment.center, // Vertically center the column
//                                               crossAxisAlignment: CrossAxisAlignment.center, // Horizontally center the column
//                                               children: [
//                                                 // Top Arabic Text
//                                                 Text(
//                                                   'ريفيير',
//                                                   textAlign: TextAlign.center,
//                                                   style: GoogleFonts.inter(
//                                                     color: Colors.white,
//                                                     fontSize: width / 29.56,
//                                                     fontWeight: FontWeight.w900,
//                                                     height: 1.1,
//                                                   ),
//                                                 ),
//                                                 sizedBoxHT10,
//
//                                                 // Middle Text
//                                                 Text(
//                                                   'bottles left in\nyour plan!',
//                                                   textAlign: TextAlign.center,
//                                                   style: GoogleFonts.poppins(
//                                                     color: Colors.white,
//                                                     fontSize: 24,
//                                                     fontWeight: FontWeight.w900,
//                                                   ),
//                                                 ),
//                                                 sizedBoxHT10,
//
//                                             Text(
//                                               subValue.numberForSub.toString(),
//                                               style: GoogleFonts.poppins(
//                                                 color: Colors.white,
//                                                 fontSize: 90,
//                                                 fontWeight: FontWeight.w900,
//                                               ),
//                                             ),
//
//                                             // Button
//                                             ElevatedButton(
//                                               onPressed: () {
//                                                 callNext(CouponPageSubApp(), context);
//                                               },
//                                               style: ElevatedButton.styleFrom(
//                                                 backgroundColor: Color(0xffFEE700).withOpacity(1),
//                                                 padding: EdgeInsets.symmetric(
//                                                   horizontal: width * 0.10,
//                                                   vertical: width * 0.02,
//                                                 ),
//                                                 shape: RoundedRectangleBorder(
//                                                   borderRadius: BorderRadius.circular(width * 0.05),
//                                                 ),
//                                               ),
//                                               child: Text(
//                                                 'Refill Coupon',
//                                                 style: GoogleFonts.poppins(
//                                                   fontSize: 12,
//                                                   color: Colors.black,
//                                                   fontWeight: wt700,
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             )
//
//                                 ://Second Container
//                             Container(
//                               height: 340,
//                               padding: EdgeInsets.symmetric(horizontal: width / 19.56, vertical: 12),
//                               decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(33),
//                                   color: Colors.white,
//                                   border: Border.all(color: CupertinoColors.inactiveGray.withOpacity(0.10),width: 1)
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Column(
//                                     children: [
//                                       sizedBoxHT10,
//                                       Image.asset(
//                                         "assets/icons/rivieraIcon.png",scale: 4,
//                                       ),
//                                       sizedBoxHT10,
//                                       Image.asset(
//                                         "assets/gif/couponEnd.gif",
//                                         height: 100,
//                                         width: 100,
//                                         fit: BoxFit.contain,
//                                       ),
//                                       // Timer Text
//                                       Text(
//                                         "Coupon Expired",
//                                         style: TextStyle(
//                                           color: Colors.red,
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       sizedBoxHT10,
//                                       Text(
//                                         "Your current coupons have expired.\nTap the 'Refill Coupon' button to add \na new one.",
//                                         textAlign: TextAlign.center,
//                                         style: TextStyle(
//                                           color: Colors.black,
//                                           fontSize: 12,
//                                         ),
//                                       ),
//
//                                     ],
//                                   ),
//                                   sizedBoxHT25,
//                                   ElevatedButton(
//                                     onPressed: () {
//                                       CouponPageSubApp();
//                                     },
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Color(0xff2C3F9D).withOpacity(1),
//                                       padding: EdgeInsets.symmetric(
//                                         horizontal: width * 0.10,
//                                         vertical: width * 0.02,
//                                       ),
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(width * 0.05),
//                                       ),
//                                     ),
//                                     child: Text(
//                                       'Refill Coupon',
//                                       style: GoogleFonts.poppins(
//                                         fontSize: 11,
//                                         color: Colors.white,
//                                         fontWeight: wt700,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//
//
//                             SizedBox(width: 7,),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 SizedBox(width: width / 34.56),
//                                 dynamicContainerSubApp(
//                                   imagePath: "assets/Coupons For Grid.png",
//                                   text: 'Coupons',
//                                   height: 164,
//                                   width: width / 2.90,
//                                   scale: 3.20,
//                                   onTap: () {
//                                     callNext(CouponPageSubApp(), context);
//                                   },
//                                 ),
//                                 sizedBoxHT17,
//                                 dynamicContainerSubApp(
//                                   imagePath: "assets/galonBottle For Grid.png",
//                                   text: 'Five Gallon Bottle',
//                                   height: 164,
//                                   width: width / 2.90,
//                                   scale: 4.60,
//                                   onTap: () {
//                                     callNext(FiveGallonBottlePageSubApp(), context);
//                                   },
//                                 ),
//                               ],
//                             )
//                           ],
//                         ),
//                         sizedBoxHT10,
//                         Row(
//                           children: [
//                             dynamicContainerSubApp(
//                               imagePath: "assets/accessForGrid.png",
//                               text: 'Accessories',
//                               height: 135,
//                               width: width / 2.30,scale:  4.30,
//                               onTap: () {
//                                 callNext(AccessoriesPageSubApp(), context);
//                               },
//                             ),
//                             Spacer(),
//                             dynamicContainerSubApp(
//                               imagePath: "assets/small bottles For Grid.png",
//                               text: 'Small Bottles',
//                               height: 135,
//                               width: width / 2.30,scale:  4.30,
//                               onTap: () {
//                                 callNext(SmallBottleScreenSubscribedCA(), context);
//                                 }, ), ], ),  ],   ),
//                     //Coupons Divaider
//                     SizedBox(height: height/44.78,),
//                     Center(
//                       child: SizedBox(
//                         width: width / 1.11,
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: Container(
//                                 margin:  EdgeInsets.only(right: 10),
//                                 height: 1,
//                                 color: Color(0xffEDEDED).withOpacity(1),
//                               ),
//                             ),
//                             Text_Widget(
//                               text: 'Coupons',
//                               fontSize: font14,
//                               fontweight: wt500,
//                               color: black5454,
//                             ),
//                             Expanded(
//                               child: Container(
//                                 margin:  EdgeInsets.only(left: 10),
//                                 height: 1,
//                                 color: Color(0xffEDEDED).withOpacity(1),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(
//                       height: height / 56.78,
//                     ),
//                     Stack(
//                       children: [
//                         Container(padding: EdgeInsets.all(10),
//                           height: height / 2.0,
//                           //color: Colors.transparent,
//                           child: ListView(
//                             scrollDirection: Axis.horizontal,
//                             children: List.generate(downNmae.length, (subIndex) {
//           return Stack(
//           alignment: Alignment.center,
//           children: [
//           // Main Card Container with Shadow
//           InkWell(
//           onTap: () {
//           callNext(BestOfferSC(), context);
//           },
//           child: Container(margin: EdgeInsets.all(5),
//           decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(28),
//           boxShadow: [
//           BoxShadow(
//           color: Colors.black.withOpacity(0.10),
//           spreadRadius: 0,
//           blurRadius: 7,
//           offset: Offset(0, 5),
//           ),
//           ],
//           ),
//           child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//           // Gradient Container
//           Container(
//           width: width / 1.50,
//           height: height / 3.50,
//           decoration: BoxDecoration(
//           gradient: LinearGradient(
//           colors: [
//           Color(0xFFE0F7FA),
//           Colors.blue.withOpacity(0.44),
//           ],
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//           ),
//           borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(28),
//           topRight: Radius.circular(28),
//           ),
//           ),
//           child: ClipRRect(
//           borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(28),
//           topRight: Radius.circular(28),
//           ),
//           child: Image.asset(
//           "assets/watterbackground.png",
//           fit: BoxFit.fill,
//           ),
//           ),
//           ),
//           // Spacer for the overlapped image
//           SizedBox(height: 40),
//           Padding(
//           padding: EdgeInsets.symmetric(horizontal: 12),
//           child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//           Text(
//           "Buy 60 Five Gallon Bottle",
//           style: GoogleFonts.poppins(
//           fontSize: 14,
//           fontWeight: FontWeight.w400,
//           ),
//           ),
//           SizedBox(height: height / 130.78),
//           Container(
//           width: width / 5.68,
//           decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(34),
//           color: Colors.red.withOpacity(0.15),
//           ),
//           child: Center(
//           child: Text(
//           "Add-Ons",
//           style: GoogleFonts.poppins(
//           fontSize: 12,
//           color: Color(0xffD64700).withOpacity(1),
//           fontWeight: wt400,
//           ),
//           ),
//           ),
//           ),
//           SizedBox(height: height / 130.78),
//           Text(
//           "10 FIVE GALLON +",
//           style: GoogleFonts.poppins(
//           fontSize: 15,
//           fontWeight: FontWeight.w400,
//           ),
//           ),
//           SizedBox(height: 2),
//           Text(
//           "COOLER FREE",
//           style: GoogleFonts.poppins(
//           fontSize: 15,
//           fontWeight: FontWeight.w400,
//           ),
//           ),
//           ],
//           ),
//           ),
//           ],
//           ),
//           ),
//           ),
//           // Overlapping Bottle Group Image
//           Positioned(
//           top: 45,
//           child: Image.asset(
//           "assets/bottleGroup.png",
//           scale: 6.5,
//           ),
//           ),
//           // Positioned Price Text
//           Positioned(
//           left: width / 2.56,
//           bottom: height / 2.40,
//           child: Text(
//           "420 AED",
//           style: GoogleFonts.balooChettan2(
//           color: Colors.white,
//           fontSize: font22,
//           fontWeight: wt800,
//           ),
//           ),
//           ),
//           // Add the GIF Positioned on the left
//           Positioned(
//           left: width / 44.56,
//           bottom: height / 2.80,
//           child: Image.asset(
//           "assets/gif/offer.gif",
//           width: 120,
//           height: 120,
//           ),
//           ),
//           ],
//           SizedBox(height: height/56.78,),
//           Stack(
//           children: [
//           Container(
//           height: height / 2.10,
//           color: Colors.transparent,
//           child: ListView(
//           scrollDirection: Axis.horizontal,
//           children: List.generate(downNmae.length, (subIndex) {
//           return InkWell(
//           onTap: () {
//           callNext(BestOfferSC(), context);
//           },
//           child:
//           Container(
//           margin: EdgeInsets.symmetric(horizontal: 8),
//           width: width / 1.55,
//           child: Stack(
//           alignment: Alignment.center,
//           children: [
//           // Main Card Container
//           Container(
//           decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(28),
//           ),
//
//           child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//           // Gradient Container
//           Container(
//           width: width / 1.50,
//           height: height / 3.50,
//           decoration: BoxDecoration(
//           gradient: LinearGradient(
//           colors: [
//           Color(0xFFE0F7FA),
//           Colors.blue.withOpacity(0.44),
//           ],
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//           ),
//           borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(28),
//           topRight: Radius.circular(28),
//           ),
//           ),
//           child: ClipRRect(
//           borderRadius: BorderRadius.only(
//           topLeft: Radius.circular(28),
//           topRight: Radius.circular(28),
//           ),
//           child: Image.asset(
//           "assets/watterbackground.png",
//           fit: BoxFit.fill,
//           ),
//           ),
//           ),
//           // Spacer for the overlapped image
//           SizedBox(height: 30),
//           Padding(
//           padding: EdgeInsets.symmetric(horizontal: 12),
//           child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//           Text(
//           "Buy 60 Five Gallon Bottle",
//           style: GoogleFonts.poppins(
//           fontSize: width / 25.68,
//           fontWeight: FontWeight.w400,
//           ),
//           ),
//           SizedBox(height: height / 130.78),
//           Container(
//           width: width / 5.68,
//           decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(34),
//           color: Colors.red.withOpacity(0.15),
//           ),
//           child: Center(
//           child: Text(
//           "Add-Ons",
//           style: GoogleFonts.poppins(
//           fontSize: 11,
//           color: Color(0xffD64700).withOpacity(1),
//           fontWeight: wt400,
//           ),
//           ),
//           ),
//           ),
//           SizedBox(height: height / 130.78),
//           Text(
//           "10 FIVE GALLON +",
//           style: GoogleFonts.poppins(
//           fontSize: width / 25.68,
//           fontWeight: FontWeight.w400,
//           ),
//           ),
//           SizedBox(height: 2),
//           Text(
//           "COOLER FREE",
//           style: GoogleFonts.poppins(
//           fontSize: width / 25.68,
//           fontWeight: FontWeight.w400,
//           ),
//           ),
//           ],
//           ),
//           ),
//           ],
//           ),
//           ),
//           // Overlapping Bottle Group Image
//           Positioned(
//           top: 44,
//           child: Image.asset(
//           "assets/bottleGroup.png",
//           width: 240,
//           height: 240,
//           ),
//           ),
//
//           // Positioned Price Text
//           Positioned(
//           left: width / 2.56,
//           bottom: height / 2.40,
//           child: Text(
//           "420 AED",
//           style: GoogleFonts.balooChettan2(
//           color: Colors.white,
//           fontSize: font22,
//           fontWeight: wt800,
//           ),
//           ),
//           ),
//           // Add the GIF Positioned on the left
//           Positioned(
//           left: width/44.56,
//           bottom: height / 2.80,
//           child: Image.asset(
//           "assets/gif/offer.gif",
//           width: 120,
//           height: 120,
//           ),
//           ),
//           ],
//           ),
//           )
//
//
//           );
//           }),
//           ),
//           ),
//           ],
//           ),
//           // Positioned Price Text
//           Positioned(
//           left: width / 2.56,
//           bottom: height / 2.40,
//           child: Text(
//           "420 AED",
//           style: GoogleFonts.balooChettan2(
//           color: Colors.white,
//           fontSize: font22,
//           fontWeight: wt800,
//           ),
//           ),
//           ),
//           // Add the GIF Positioned on the left
//           Positioned(
//           left: width/44.56,
//           bottom: height / 2.80,
//           child: Image.asset(
//           "assets/gif/offer.gif",
//           width: 120,
//           height: 120,
//           ),
//           ),
//           );
//           }  )
//                               ))],
//                                     ),
//                                      ])
//                               ));
//                                 });
//                               ),
//                               );
//                           ],
//                         ),
//
//                         //CustommerSupport Container
//                         SizedBox(height: height/58.87,),
//                         CustomerSupportContainerSubApp(),
//
//
//                         //last List....
//                         SizedBox(height: height/23.87,),
//                         LastListSubApp(),
//
//                         //Phone Order Devaider
//                         SizedBox(height: height/23.87,),
//                         Center(
//                           child: SizedBox(
//                             width: width / 1.11,
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   child: Container(
//                                     margin:  EdgeInsets.only(right: 10),
//                                     height: 1,
//                                     color: Color(0xffEDEDED).withOpacity(1),
//                                   ),
//                                 ),
//                                 Text_Widget(
//                                   text: 'Phone Order',
//                                   fontSize: font14,
//                                   fontweight: wt500,
//                                   color: black5454,
//                                 ),
//                                 Expanded(
//                                   child: Container(
//                                     margin:  EdgeInsets.only(left: 10),
//                                     height: 1,
//                                     color: Color(0xffEDEDED).withOpacity(1),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//
//                         //PhoneOrder Container
//                         SizedBox(height: height/58.87,),
//                         PhoneOrderContainerSubApp(),
//
//
//
//                     //why us Devaider
//                     SizedBox(height: height/23.87,),
//                     Center(
//                       child: SizedBox(
//                         width: width / 1.11,
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: Container(
//                                 margin:  EdgeInsets.only(right: 10),
//                                 height: 1,
//                                 color: Color(0xffEDEDED).withOpacity(1),
//                               ),
//                             ),
//                             Text_Widget(
//                               text: 'Why Us?',
//                               fontSize: font14,
//                               fontweight: wt500,
//                               color: black5454,
//                             ),
//                             Expanded(
//                               child: Container(
//                                 margin:  EdgeInsets.only(left: 10),
//                                 height: 1,
//                                 color: Color(0xffEDEDED).withOpacity(1),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//
//                         PageDownLastListSubApp()
//
//
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             )
//           )
//         }
//     );
//   }
// }
//
// Widget SearchBarWidgetForSubApp(BuildContext context) {
//   double width = MediaQuery.of(context).size.width;
//   double height = MediaQuery.of(context).size.height;
//   return Container(
//     height: height/16.10,
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(22),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.1),
//           blurRadius: 8,
//           offset: Offset(4, 4),
//         ),
//       ],
//     ),
//     child: TextField(
//       decoration: InputDecoration(
//         hintText: 'Search ',
//         hintStyle: GoogleFonts.roboto(
//             fontWeight: wt400,
//             color: grey9B9B,
//             fontSize: font14
//         ),
//         suffixIcon: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               height: 24,
//               width: 1,
//               color: grey9B9B.withOpacity(0.45),
//             ),
//             Padding(
//               padding: EdgeInsets.only(right: 10, left: 10),
//               child: Image.asset('assets/SearchIcon.png', scale: 1),
//             ),
//           ],
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide(color: Colors.transparent),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide(color: Colors.transparent),
//         ),
//         contentPadding: EdgeInsets.symmetric(horizontal: 16),
//       ),
//     ),
//   );
// }
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/FiveGallonBottle/Five%20GallonBottle%20Page.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Home/views/bestOfferSC.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/Accessories/Accessories Page.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/Coupon/CouponPage.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/FiveGallonBottle/FiveGallonBottle DetailsPageGuestApp.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/Home Screen/HomeScreenForGuestCustomerApp.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/Widget/Carousal Builder.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/Widget/LastList Widget.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/bestOfferScreen.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/smallBottle/smallBottleScreen.dart';
import '../../../../Login Screen/registrationScreen.dart';
import '../../../../LoginCustomer/Views/Home Screen/Widget/LocationSelectionWidgetLogInApp.dart';
import '../../chatWithUSub.dart';
import '../notificationScreen/notificationScreenSubsc_CA.dart';
import '../smallBottleSubscribed/smallBottleScreen.dart';
import '../../../../LoginCustomer/Views/Home Screen/Widget/NotificationAnimationLoginApp.dart';
import 'AccessoriesPageSubApp/AccessoriesPageSubApp.dart';
import 'CouponPage/CouponPageSubApp.dart';
import 'FiveGallonBottleSubApp/FiveGallonBottlePageSubApp.dart';
import 'Widget/CustomCarouselSubAppCustomer.dart';
import 'Widget/CustomerSupportContainerSubApp.dart';
import 'Widget/LastListSubApp.dart';
import 'Widget/LocationSelectionWidgetSubApp.dart';
import 'Widget/NotificationWidgetSubApp.dart';
import 'Widget/PhoneOrderContainerSubApp.dart';
import 'Widget/SearchBarForSubscriberApp.dart';
import 'Widget/dynamicContainerSubApp.dart';
import 'Widget/lastDownListSubApp.dart';
import 'package:shared_preferences/shared_preferences.dart';


class HomeScreenForSubscriberApp extends StatelessWidget {
  String customerId;
  String customerName;
  String registerType;
  final SubscriberProvider subValue = SubscriberProvider();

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
    CouponPageGuestApp(from: '',),
    FiveGallonBottlePageGuestApp(),
    AccessoriesPage(),
    SmallBottleScreen(),
  ];

  HomeScreenForSubscriberApp({super.key,required this.customerId,required this.registerType,required this.customerName});
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Consumer<SubscriberProvider>(builder: (context, value, child) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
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
                        builder: (context) => LocationSelectionWidgetSubApp(),
                      );
                    },
                    child: Image.asset(
                      "assets/icons/locationIconForLoginCustomer.png",
                      scale: 4,
                    ),
                  ),
                  SizedBox(width: width / 45.67),
                  Consumer<CustomerProvider>(
                      builder: (context,custPro,_) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: custPro.cityName,
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                            Text_Widget(
                              text: custPro.subLocality,
                              fontSize: font12,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                          ],
                        );
                      }
                  ),
                ],
              ),
              Spacer(),
              Consumer<CustomerProvider>(
                builder: (context,custPro,_) {
                  return InkWell(
                    onTap: () async {

                        callNext(chatWithUSub(), context);
                    },
                    child: Image.asset(
                      "assets/gif/chatGif.gif",
                      width: 70,
                      height: 70,
                    ),
                  );
                }
              ),
              NotificationBellWidgetSubApp(),
            ],
          ),
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Consumer<CustomerProvider>(
            builder: (context,val,_) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: width / 38.45),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // Search bar
                    SearchBarWidgetForSubApp(context),

                    // First Carousal......
                    SizedBox(
                      height: height / 44.78,
                    ),
                    Consumer<CustomerProvider>(
                        builder: (context,custPro,_) {
                          return
                            custPro.listBannersLoader?const Center(
                              child: SizedBox(
                                width: 35,
                                height: 35,
                                child: Center(child: CircularProgressIndicator()),
                              ),
                            ):
                            custPro.bannersList.isEmpty?const Center(child: Text("No banners available")):const CustomCarousel();
                        }
                    ),

                    //Divider
                    if(customerId.isNotEmpty && val.isAnyPendingOrder == true) SizedBox(
                      height: height / 44.78,
                    ),
                    if(customerId.isNotEmpty && val.isAnyPendingOrder == true) Center(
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
                              text: 'Next Service Day',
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

                    // SizedBox(height: height/44.78,),
                    if(customerId.isNotEmpty && val.isAnyPendingOrder == true)Stack(
                      children: [
                        Container(
                          padding: EdgeInsets.only(top: 20),
                          color: Colors.transparent,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: width / 20.56, vertical: 12),
                            decoration: BoxDecoration(
                              color: Color(0xffFFF9E9).withOpacity(1),
                              borderRadius: BorderRadius.circular(23),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "$customerName,",
                                  fontSize: 22,
                                  fontweight: wt600,
                                  color: Color(0xffEBA500).withOpacity(1),
                                ),
                                Text_Widget(
                                  text:
                                      "Your order successfully placed.Our sales representative"
                                      "\nwill contact you soon.   After the back end team verification,"
                                      "\nthe  delivery day & route as well as sales man  contact "
                                      "details will be shown.",
                                  fontSize: width / 37.50,
                                  fontweight: wt500,
                                  color: Colors.black,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: height / 10.67,
                          right: 0,
                          child: Container(
                            height: width / 7,
                            width: width / 7,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/gif/infrom.gif'),
                                scale: 6,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    //bottle left Container
                    sizedBoxHT20,
                    if(customerId.isNotEmpty)Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            //First Container
                            // subValue.numberForSub != 0
                            //     ? Expanded(
                            //         child: Container(
                            //           width: double.infinity,
                            //           height: 340,
                            //           decoration: BoxDecoration(
                            //             borderRadius: BorderRadius.circular(25),
                            //             image: DecorationImage(
                            //               image: AssetImage(
                            //                   "assets/countContainer.png"),
                            //               fit: BoxFit.cover,
                            //             ),
                            //           ),
                            //           child: Container(
                            //             decoration: BoxDecoration(
                            //               borderRadius: BorderRadius.circular(25),
                            //               gradient: LinearGradient(
                            //                 begin: Alignment.topCenter,
                            //                 end: Alignment.bottomCenter,
                            //                 colors: [
                            //                   Colors.transparent,
                            //                   Colors.black.withOpacity(0.4),
                            //                 ],
                            //               ),
                            //             ),
                            //             child: Stack(
                            //               children: [
                            //                 Positioned(
                            //                   top: 134,
                            //                   left: 0,
                            //                   right: 0,
                            //                   child: ClipRRect(
                            //                     borderRadius:
                            //                         BorderRadius.circular(10),
                            //                     child: Opacity(
                            //                       opacity: 0.3,
                            //                       child: SizedBox(
                            //                         width: double.infinity,
                            //                         height: 130,
                            //                         child: Image.asset(
                            //                           "assets/gif/homeWatterFlow.gif",
                            //                           fit: BoxFit.cover,
                            //                         ),
                            //                       ),
                            //                     ),
                            //                   ),
                            //                 ),
                            //
                            //                 // Content Layer
                            //                 Positioned.fill(
                            //                   child: Column(
                            //                     mainAxisAlignment: MainAxisAlignment
                            //                         .center, // Vertically center the column
                            //                     crossAxisAlignment: CrossAxisAlignment
                            //                         .center, // Horizontally center the column
                            //                     children: [
                            //                       // Top Arabic Text
                            //                       Text(
                            //                         'ريفيير',
                            //                         textAlign: TextAlign.center,
                            //                         style: GoogleFonts.inter(
                            //                           color: Colors.white,
                            //                           fontSize: width / 29.56,
                            //                           fontWeight: FontWeight.w900,
                            //                           height: 1.1,
                            //                         ),
                            //                       ),
                            //                       sizedBoxHT10,
                            //
                            //                       // Middle Text
                            //                       Text(
                            //                         'bottles left in\nyour plan!',
                            //                         textAlign: TextAlign.center,
                            //                         style: GoogleFonts.poppins(
                            //                           color: Colors.white,
                            //                           fontSize: 24,
                            //                           fontWeight: FontWeight.w900,
                            //                         ),
                            //                       ),
                            //                       sizedBoxHT10,
                            //                       Text(
                            //                         subValue.numberForSub
                            //                             .toString(),
                            //                         style: GoogleFonts.poppins(
                            //                           color: Colors.white,
                            //                           fontSize: 90,
                            //                           fontWeight: FontWeight.w900,
                            //                         ),
                            //                       ),
                            //
                            //                       // Button
                            //                       ElevatedButton(
                            //                         onPressed: () {
                            //                           callNext(CouponPageSubscriberApp(),
                            //                               context);
                            //                         },
                            //                         style: ElevatedButton.styleFrom(
                            //                           backgroundColor:
                            //                               Color(0xffFEE700)
                            //                                   .withOpacity(1),
                            //                           padding: EdgeInsets.symmetric(
                            //                             horizontal: width * 0.10,
                            //                             vertical: width * 0.02,
                            //                           ),
                            //                           shape: RoundedRectangleBorder(
                            //                             borderRadius:
                            //                                 BorderRadius.circular(
                            //                                     width * 0.05),
                            //                           ),
                            //                         ),
                            //                         child: Text(
                            //                           'Refill Coupon',
                            //                           style: GoogleFonts.poppins(
                            //                             fontSize: 12,
                            //                             color: Colors.black,
                            //                             fontWeight: wt700,
                            //                           ),
                            //                         ),
                            //                       ),
                            //                     ],
                            //                   ),
                            //                 ),
                            //               ],
                            //             ),
                            //           ),
                            //         ),
                            //       )
                            //     : //Second Container
                            //     Expanded(
                            //         child: Container(
                            //           height: 340,
                            //           padding: EdgeInsets.symmetric(vertical: 12),
                            //           decoration: BoxDecoration(
                            //               borderRadius: BorderRadius.circular(33),
                            //               color: Colors.white,
                            //               border: Border.all(
                            //                   color: CupertinoColors.inactiveGray
                            //                       .withOpacity(0.10),
                            //                   width: 1)),
                            //           child: Column(
                            //             crossAxisAlignment:
                            //                 CrossAxisAlignment.center,
                            //             children: [
                            //               Column(
                            //                 children: [
                            //                   sizedBoxHT10,
                            //                   Image.asset(
                            //                     "assets/icons/rivieraIcon.png",
                            //                     scale: 4,
                            //                   ),
                            //                   sizedBoxHT10,
                            //                   Image.asset(
                            //                     "assets/gif/couponEnd.gif",
                            //                     height: 100,
                            //                     width: 100,
                            //                     fit: BoxFit.contain,
                            //                   ),
                            //                   // Timer Text
                            //                   Text(
                            //                     "Coupon Expired",
                            //                     style: TextStyle(
                            //                       color: Colors.red,
                            //                       fontSize: 18,
                            //                       fontWeight: FontWeight.bold,
                            //                     ),
                            //                   ),
                            //                   sizedBoxHT10,
                            //                   Text(
                            //                     "Your current coupons have expired.\nTap the 'Refill Coupon' button to add \na new one.",
                            //                     textAlign: TextAlign.center,
                            //                     style: TextStyle(
                            //                       color: Colors.black,
                            //                       fontSize: 12,
                            //                     ),
                            //                   ),
                            //                 ],
                            //               ),
                            //               sizedBoxHT25,
                            //               ElevatedButton(
                            //                 onPressed: () {
                            //                   CouponPageSubscriberApp();
                            //                 },
                            //                 style: ElevatedButton.styleFrom(
                            //                   backgroundColor:
                            //                       Color(0xff2C3F9D).withOpacity(1),
                            //                   padding: EdgeInsets.symmetric(
                            //                     horizontal: width * 0.10,
                            //                     vertical: width * 0.02,
                            //                   ),
                            //                   shape: RoundedRectangleBorder(
                            //                     borderRadius: BorderRadius.circular(
                            //                         width * 0.05),
                            //                   ),
                            //                 ),
                            //                 child: Text(
                            //                   'Refill Coupon',
                            //                   style: GoogleFonts.poppins(
                            //                     fontSize: 11,
                            //                     color: Colors.white,
                            //                     fontWeight: wt700,
                            //                   ),
                            //                 ),
                            //               ),
                            //             ],
                            //           ),
                            //         ),
                            //       ),
                            //
                            // SizedBox(
                            //   width: 7,
                            // ),
                            // Column(
                            //   crossAxisAlignment: CrossAxisAlignment.start,
                            //   mainAxisAlignment: MainAxisAlignment.start,
                            //   children: [
                                 // SizedBox(width: width / 34.56),
                                Consumer<CustomerProvider>(
                                    builder: (context,custPro,_) {
                                    return dynamicContainerSubApp(
                                      imagePath: "assets/Coupons For Grid.png",
                                      text: 'Coupons',
                                      // height: 164,
                                      height: 135,
                                      width: width / 2.30,
                                      // width: width / 2.90,
                                      scale: 4.2,
                                      // scale: 3.20,
                                      onTap: () async {
                                        SharedPreferences prefs = await SharedPreferences.getInstance();
                                        String? region = prefs.getString("region");
                                        if(custPro.couponListLoader){
                                          return;
                                        }
                                        custPro.fetchCartProducts();
                                        custPro.fetchCoupons();
                                        callNext(CouponPageGuestApp(from: '',),context);
                                        // callNext(CouponPageSubscriberApp(), context);
                                      },
                                    );
                                  }
                                ),
                            //     sizedBoxHT17,
                            //     Consumer<CustomerProvider>(
                            //         builder: (context,custPro,_) {
                            //         return dynamicContainerSubApp(
                            //           imagePath: "assets/galonBottle For Grid.png",
                            //           text: 'Five Gallon Bottle',
                            //           height: 164,
                            //           width: width / 2.90,
                            //           scale: 4.60,
                            //           onTap: () {
                            //             if(custPro.productFiveGallonLoader){
                            //               return;
                            //             }
                            //             custPro.fetchFiveGallon("Al Barsha");
                            //             callNext(FiveGallonBottlePageGuestApp(), context);
                            //             // callNext(FiveGallonBottlePageSubApp(), context);
                            //           },
                            //         );
                            //       }
                            //     ),
                            //   ],
                            // )
                            Spacer(),
                            Consumer<CustomerProvider>(
                                builder: (context,custPro,_) {
                                  return dynamicContainerSubApp(
                                    imagePath: "assets/galonBottle For Grid.png",
                                    text: 'Five Gallon Bottle',
                                    height: 135,
                                    // height: 164,
                                    width: width / 2.30,
                                    // width: width / 2.90,
                                    scale: 4.8,
                                    // scale: 4.60,
                                    onTap: () async {
                                      SharedPreferences prefs = await SharedPreferences.getInstance();
                                      String? region = prefs.getString("region");
                                      if(custPro.productFiveGallonLoader){
                                        return;
                                      }
                                      custPro.fetchCartProducts();
                                      custPro.fetchFiveGallon(region!);
                                      callNext(FiveGallonBottlePageGuestApp(), context);
                                      // callNext(FiveGallonBottlePageSubApp(), context);
                                    },
                                  );
                                }
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Consumer<CustomerProvider>(
                                builder: (context,custPro,_) {
                                return dynamicContainerSubApp2(
                                  imagePath: "assets/accessForGrid.png",
                                  text: 'Accessories',
                                  height: 135,
                                  width: width / 2.30,
                                  scale: 4.30,
                                  onTap: () async {
                                    SharedPreferences prefs = await SharedPreferences.getInstance();
                                    String? region = prefs.getString("region");
                                    // callNext(AccessoriesPageSubApp(), context);
                                    if(custPro.productAccessoriesLoader){
                                      return;
                                    }
                                    custPro.fetchCartProducts();
                                    custPro.fetchAccessories(region!);
                                    callNext(AccessoriesPage(), context);
                                  },
                                );
                              }
                            ),
                            Spacer(),
                            Consumer<CustomerProvider>(
                                builder: (context,custPro,_) {
                                return dynamicContainerSubApp2(
                                  imagePath: "assets/small bottles For Grid.png",
                                  text: 'Small Bottles',
                                  height: 135,
                                  width: width / 2.30,
                                  scale: 4.30,
                                  onTap: () async {
                                    SharedPreferences prefs = await SharedPreferences.getInstance();
                                    String? region = prefs.getString("region");
                                    if(custPro.productPetBottlesLoader){
                                      return;
                                    }
                                    custPro.fetchCartProducts();
                                    custPro.fetchPetBottles(region!);
                                    callNext(SmallBottleScreen(), context);
                                    // callNext(SmallBottleScreenSubscribedCA(), context);
                                  },
                                );
                              }
                            ),
                          ],
                        ),
                      ],
                    ),
                    if(customerId.isEmpty)
                      Consumer<CustomerProvider>(
                        builder: (context1,custPro,_) {
                          return Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const ScrollPhysics(),
                              padding: EdgeInsets.zero,
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 8.0,
                                  mainAxisSpacing: 18.0,
                                  childAspectRatio: 1.35),
                              itemCount: imageForGrid.length,
                              itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: () {
                                    custPro.fetchCartProducts();
                                    callFunctionsForGrid(index,custPro,context);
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
                                          offset: const Offset(0, 4),
                                          blurRadius: 10,
                                          spreadRadius: -4,
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Flexible(
                                          child: FittedBox(
                                            child: Image.asset(
                                              imageForGrid[index],
                                              fit: BoxFit.scaleDown,
                                              scale: index == 1 ? 4 : 3.99,
                                            ),
                                          ),
                                        ),
                                        FittedBox(
                                          child: Text(
                                            gridNames[index],
                                            style: GoogleFonts.balooChettan2(
                                              fontSize: 13,
                                              color: blue3F9D,
                                              fontWeight: wt900,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        }
                    ),
                    //Coupons Divaider
                    SizedBox(
                      height: height / 44.78,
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
                    Consumer<CustomerProvider>(
                        builder: (context1,custPro1,_) {
                          return  custPro1.couponListLoader?const Center(child: SizedBox(
                              width: 35,
                              height: 35,
                              child: CircularProgressIndicator())):
                          custPro1.couponsDataList.isEmpty?const Center(child: Padding(
                            padding: EdgeInsets.only(top: 10.0),
                            child: Text("No Coupons Available"),
                          )):Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                height: 450,
                                // color: Colors.red,
                                child: Consumer<CustomerProvider>(
                                    builder: (context2,custPro,_) {
                                      return
                                        ListView(
                                          scrollDirection: Axis.horizontal,
                                          children: List.generate(custPro.couponsDataList.length, (subIndex) {
                                            var item = custPro.couponsDataList[subIndex];
                                            return
                                              InkWell(
                                                onTap: () {
                                                  if(custPro.similarCouponLoader){
                                                    return;
                                                  }
                                                  custPro.fetchSimilarCoupons(item.couponId);
                                                  callNext(BestOfferScreen(couponData: item,), context);
                                                  // callNext(BestOfferSC(), context);
                                                },
                                                highlightColor: Colors.transparent,
                                                splashColor: Colors.transparent,
                                                child: Stack(
                                                  alignment: Alignment.center,
                                                  children: [
                                                    // Main Card Container with Shadow
                                                    FittedBox(
                                                      child: Container(margin: const EdgeInsets.all(5),
                                                        decoration: BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius: BorderRadius.circular(28),
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color: Colors.black.withOpacity(0.10),
                                                              spreadRadius: 0,
                                                              blurRadius: 7,
                                                              offset: const Offset(0, 5),
                                                            ),
                                                          ],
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
                                                                    const Color(0xFFE0F7FA),
                                                                    Colors.blue.withOpacity(0.44),
                                                                  ],
                                                                  begin: Alignment.centerLeft,
                                                                  end: Alignment.centerRight,
                                                                ),
                                                                borderRadius: const BorderRadius.only(
                                                                  topLeft: Radius.circular(28),
                                                                  topRight: Radius.circular(28),
                                                                ),
                                                              ),
                                                              child: ClipRRect(
                                                                borderRadius: const BorderRadius.only(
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
                                                            const SizedBox(height: 20),
                                                            Padding(
                                                              padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 15),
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
                                                                    padding: const EdgeInsets.symmetric(horizontal:8),
                                                                    decoration: BoxDecoration(
                                                                      borderRadius: BorderRadius.circular(34),
                                                                      color: Colors.red.withOpacity(0.15),
                                                                    ),
                                                                    child: Center(
                                                                      child: Text(
                                                                        "Add-Ons",
                                                                        style: GoogleFonts.poppins(
                                                                          fontSize: 12,
                                                                          color: const Color(0xffD64700).withOpacity(1),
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
                                                                  const SizedBox(height: 2),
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
                                                    ),
                                                    // Overlapping Bottle Group Image
                                                    Positioned(
                                                      // top: 45,
                                                      child: Container(
                                                          width: width / 1.50,
                                                          child: Image.network(item.couponImage,fit: BoxFit.fitWidth,)),
                                                    ),
                                                    // Positioned Price Text
                                                    Positioned(
                                                      right: width/25.5,
                                                      bottom: height / 2.26,
                                                      child: Text(
                                                        "${item.couponPrice.toString()} AED",
                                                        style: GoogleFonts.balooChettan2(
                                                          color: Colors.white,
                                                          fontSize: font22,
                                                          fontWeight: wt800,
                                                        ),
                                                      ),
                                                    ),
                                                    // Add the GIF Positioned on the left
                                                    Positioned(
                                                      left: 0,
                                                      top: 1,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(right: 8.0),
                                                        child: Image.asset(
                                                          "assets/gif/offer.gif",
                                                          width: 120,
                                                          height: 120,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                          }),
                                        );
                                    }
                                ),
                              ),
                            ],
                          );
                        }
                    ),

                    //CustommerSupport Container
                    SizedBox(
                      height: height / 58.87,
                    ),
                    CustomerSupportContainerSubApp(),

                    // //last List....
                    // SizedBox(
                    //   height: height / 23.87,
                    // ),
                    // Consumer<CustomerProvider>(
                    //     builder: (context1,custPro,_) {
                    //       return custPro.productPetBottlesAndAccessoriesLoader?const Center(child: SizedBox(
                    //           width: 35,
                    //           height: 35,
                    //           child: CircularProgressIndicator())):
                    //       custPro.productPetBottlesAndAccessoriesList.isEmpty?const Center(child: Padding(
                    //         padding: EdgeInsets.only(top: 10.0),
                    //         child: Text("No Coupons Available"),
                    //       )):
                    //       LastList();
                    //     }
                    // ),

                    //Phone Order Devaider
                    if(customerId.isNotEmpty && registerType == 'FALSE')SizedBox(
                      height: height / 23.87,
                    ),
                    if(customerId.isNotEmpty && registerType == 'FALSE') Center(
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
                              text: 'Phone Order',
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

                    //PhoneOrder Container
                    if(customerId.isNotEmpty && registerType == 'FALSE') SizedBox(
                      height: height / 58.87,
                    ),
                    if(customerId.isNotEmpty && registerType == 'FALSE') PhoneOrderContainerSubApp(),

                    //why us Devaider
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

                    PageDownLastListSubApp()
                  ],
                ),
              );
            }
          ),
        ),
      );
    });
  }
}

Widget SearchBarWidgetForSubApp(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;
  return Container(
    height: height / 16.10,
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
            fontWeight: wt400, color: grey9B9B, fontSize: font14),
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
