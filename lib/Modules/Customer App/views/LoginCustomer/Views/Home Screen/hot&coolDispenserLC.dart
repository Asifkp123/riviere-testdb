// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
//
// import '../../../../../../../Constants/myColors.dart';
// import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
// import '../../../../widget/containerWidget.dart';
// import '../LoginCustomerController/LogInController.dart';
// class HotCoolDispenserLC extends StatelessWidget {
//   const HotCoolDispenserLC({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     List<String> offerImg = [
//       "assets/Bottle.png",
//       "assets/miniwaterdispenser.png",
//       "assets/bottleFilled_Img.png",
//       "assets/adminImages/tissue.png",
//     ];
//     List<String> bottleName = [
//       "Riviere Manual Pump",
//       "Mini Water Dispenser",
//       "Riviere Tissue",
//       "5 Gallon Bottles",
//       "5 Gallon Bottles",
//     ];
//     List<String> coupenName = [
//       "assets/icons/success_cart.png",
//       "assets/icons/default_cart.png",
//       "assets/icons/default_cart.png",
//       "assets/icons/default_cart.png",
//
//     ];
//     List<String> price = [
//       "15 AED ",
//       "30 AED ",
//       "9 AED ",
//       "26.5 AED ",
//       "26.5 AED ",
//     ];
//     List<String> gallonFree = [
//       "15 AED ",
//       "30 AED ",
//       "9 AED ",
//       "26.5 AED ",
//       "26.5 AED ",
//     ];
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor:whiteFFFF,
//         appBar: AppBar(
//           title: Text_Widget(text: "Hot & Cool Dispenser", fontSize: 18,fontweight: FontWeight.w500),
//           centerTitle: true,
//           backgroundColor: const Color(0xFFF9F9F9),
//           // backgroundColor: greyF9F9,
//           leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
//           elevation: 0,
//         ),
//         body:
//         Stack(
//           children: [
//             // Scrollable Content
//             SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 10),
//               child: Column(
//                 children: [
//                   sizedBoxHT15,
//                   CustomCarousel(),
//                   sizedBoxHT15,
//                   // Price and Details Section
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Left Column
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "365 AED",
//                             style: const TextStyle(
//                               fontSize: 29,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.black,
//                             ),
//                           ),
//                           const SizedBox(height: 5),
//                           RichText(
//                             text: TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: "380 AED ",
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w400,
//                                     color: Colors.grey,
//                                     decoration: TextDecoration.lineThrough, // Adds line above the text
//                                   ),
//                                 ),
//                                 TextSpan(
//                                   text: "25% off",
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w400,
//                                     color: Colors.red, // Sets the color to red
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           RichText(
//                             text: TextSpan(
//                               text: "Hot & Cool Dispenser ",
//                               style: TextStyle(
//                                 color: Colors.black,  // Black color
//                                 fontSize: 16,          // Font size 16
//                                 fontWeight: FontWeight.w500,  // Font weight 500
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 5),
//                           RichText(
//                             text: TextSpan(
//                               text: "1.5Ltr X 12Psc",
//                               style: TextStyle(
//                                 color: Colors.grey,  // Grey color
//                                 fontSize: 13,         // Font size 13
//                                 fontWeight: FontWeight.w500,  // Font weight 500
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             height: height / 15,
//                             width: width / 2.1,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(26),
//                               border: Border.all(color: const Color(0xFFEBEBEB)),
//                               boxShadow: const [
//                                 BoxShadow(
//                                   color: Color(0x1F000000),
//                                   offset: Offset(0, -1),
//                                   blurRadius: 16.6,
//                                 ),
//                               ],
//                             ),
//                             child: Center(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                                 children: [
//                                   const Padding(
//                                     padding: EdgeInsets.only(left: 13),
//                                     child: Text(
//                                       "Quantity",
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w500,
//                                         color: Colors.black,
//                                       ),
//                                     ),
//                                   ),
//                                   Consumer<LogInController>(
//                                       builder: (context,logController,child) {
//                                         return Row(
//                                           children: [
//                                             GestureDetector(
//                                               onTap: () {
//                                                 logController.decrement();
//                                               },
//                                               child: Container(
//                                                 height:25,
//                                                 width:25 ,
//                                                 decoration: BoxDecoration(
//                                                     color: blue8ED0,
//                                                     borderRadius: BorderRadius.circular(20)
//                                                 ),
//                                                 child: Center(child: Icon(Icons.remove, color: Colors.white)),
//
//                                               ),
//                                             ),
//                                             SizedBox(width: 10),
//                                             Text(
//                                               "${logController.quantity}",
//                                               style: TextStyle(
//                                                 fontSize: 16,
//                                                 fontWeight: FontWeight.w500,
//                                               ),
//                                             ),
//                                             SizedBox(width: 10),
//                                             GestureDetector(
//                                               onTap: () {
//                                                 logController.increment();
//                                               },
//                                               child: Container(
//                                                 height:25,
//                                                 width:25 ,
//                                                 decoration: BoxDecoration(
//                                                     color: blue8ED0,
//                                                     borderRadius: BorderRadius.circular(20)
//                                                 ),
//                                                 child: Center(child: Icon(Icons.add, color: Colors.white)),
//
//                                               ),
//                                             ),
//                                           ],
//                                         );
//                                       }
//                                   )
//
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Text_Widget(
//                     text: "Enjoy the perfect temperature for every drink with our Hot and Cool Water Dispenser. Designed for convenience and efficiency, this dispenser offers:",
//                     fontSize: 12,
//                     fontweight: FontWeight.w400,
//                     color: Colors.black,
//                     textAlign: TextAlign.justify,
//                   ),
//                   sizedBoxHT20,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Expanded(
//                         child: Container(
//                           height: 1,
//                           color: greyEDED,
//                         ),
//                       ),
//                       sizedBoxWT10,
//                       Text_Widget(
//                         text: "Similar Products",
//                         fontSize: 14,
//                         fontweight: FontWeight.w500,
//                         color: grey5454,
//                       ),
//                       sizedBoxWT10,
//                       Expanded(
//                         child: Container(
//                           height: 1,
//                           color: greyEDED,
//                         ),
//                       ),
//                     ],
//                   ),
//                   sizedBoxHT15,
//                   GridView.builder(
//                     itemCount: offerImg.length,
//                     physics: ScrollPhysics(),
//                     shrinkWrap: true,
//
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 2,
//                         mainAxisSpacing: 5,
//                         crossAxisSpacing: 5,
//                         childAspectRatio: 0.85
//                     ),
//                     itemBuilder: (context, index) {
//                       return Container(
//                         height: 500,
//                         decoration: BoxDecoration(
//                           color: whiteFFFF,
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(color:whiteF3F3),
//                           // border: Border.all(color: const Color(0xFFEBEBEB)),
//                           boxShadow: const [
//                             BoxShadow(
//                               color: whiteF3F3,
//                               // color: Color(0x1F000000),
//                               offset: Offset(0, -1),
//                               blurRadius: 16.6,
//                             ),
//                           ],
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 5),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               sizedBoxHT20,
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Container(
//                                     height: 80,
//                                     width: 50,
//                                     decoration: BoxDecoration(
//                                       image: DecorationImage(image: AssetImage(offerImg[index])),
//                                     ),
//                                   ),
//                                   Container(
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       shape: BoxShape.circle,
//                                       boxShadow: [
//                                         BoxShadow(
//                                           color: Colors.grey.withOpacity(0.2),
//                                           offset: Offset(2, 2),
//                                           blurRadius: 6,
//                                         ),
//                                       ],
//                                     ),
//                                     child: CircleAvatar(
//                                       backgroundColor: Colors.white,
//                                       radius: 10,
//                                       child: Image(
//                                         image: AssetImage(coupenName[index]),
//                                         height: 20,
//                                       ),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                               Text_Widget(
//                                 text: bottleName[index],
//                                 fontSize: 14,
//                                 fontweight: FontWeight.w400,
//                                 color: black1111,
//                               ),
//                               sizedBoxHT5,
//                               Row(
//                                 children: [
//                                   Text_Widget(text: gallonFree[index], fontSize: 14),
//                                   RichText(
//                                     text: TextSpan(
//                                       children: [
//                                         TextSpan(
//                                           text: price[index],
//                                           style: TextStyle(
//                                             fontSize: 10,
//                                             fontWeight: FontWeight.w500,
//                                             color: Colors.grey,
//                                             decoration: TextDecoration.lineThrough,
//                                           ),
//                                         ),
//                                         TextSpan(
//                                           text: " 20% off",
//                                           style: TextStyle(
//                                             fontSize: 10,
//                                             fontWeight: FontWeight.w500,
//                                             color: Colors.red,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               sizedBoxHT5,
//                               sizedBoxWT15,
//                               Padding(
//                                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                                 child: Container(
//                                   height: height / 20,
//                                   width: width,
//                                   decoration: BoxDecoration(
//                                     color: whiteFFFF,
//                                     borderRadius: BorderRadius.circular(100),
//                                     border: Border.all(color: Color(0x1F000000)),
//                                   ),
//                                   child: Center(
//                                     child: Text_Widget(
//                                       text: "Buy Now",
//                                       fontSize: 12,
//                                       fontweight: FontWeight.w600,
//                                       color: blue2C3F,
//                                     ),
//                                   ),
//                                 ),
//                               )
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                   SizedBox(height: 32,)
//                 ],
//               ),
//             ),
//
//
//             // Fixed "Go to Cart" and "Buy Now" Buttons
//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               child:
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Adjust spacing between the containers
//                 children: [
//                   // Go to Cart Container
//                   Container(
//                     height: height / 14,
//                     width: width / 2.4,
//                     padding: const EdgeInsets.symmetric(horizontal: 30), // Padding inside the container
//                     decoration: BoxDecoration(
//                       color: whiteFFFF, // White background
//                       borderRadius: BorderRadius.circular(50), // Rounded corners
//                       border: Border.all(color: whiteFFFF, width: 2), // White border
//                     ),
//                     child: Center(
//                       child: Text_Widget( // Assuming Text_Widget exists and works properly
//                         text: 'Go to Cart',
//                         color: blue2C3F, // Blue text color
//                         fontSize: 16,
//                         fontweight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                   // Buy Now Container
//                   RoundedBlueButton(width: width/2, text: "Buy Now")
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// class CustomCarousel extends StatelessWidget {
//   final ValueNotifier<int> _currentIndex = ValueNotifier<int>(0);
//   final List<String> images = [
//     'assets/adminImages/bottlerack.png',
//     'assets/adminImages/hot&cooldispenser.png',
//   ];
//
//   CustomCarousel({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     double height = MediaQuery.of(context).size.height;
//
//     return Column(
//       children: [
//         CarouselSlider(
//           options: CarouselOptions(
//             height: height / 3,
//             viewportFraction: 1.0,
//             autoPlay: true,
//             autoPlayInterval: const Duration(seconds: 3),
//             autoPlayAnimationDuration: const Duration(milliseconds: 800),
//             autoPlayCurve: Curves.fastOutSlowIn,
//             onPageChanged: (index, reason) {
//               _currentIndex.value = index;
//             },
//           ),
//           items: images.map((image) {
//             return Builder(
//               builder: (BuildContext context) {
//                 return Container(
//                   width: width,
//                   margin: const EdgeInsets.symmetric(horizontal: 5.0),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(22),
//                     color: Colors.transparent,
//                   ),
//                   child: Image.asset(image, fit: BoxFit.fill),
//                 );
//               },
//             );
//           }).toList(),
//         ),
//         const SizedBox(height: 10),
//         ValueListenableBuilder<int>(
//           valueListenable: _currentIndex,
//           builder: (context, currentIndex, child) {
//             return Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: images.asMap().entries.map((entry) {
//                 final bool isSelected = currentIndex == entry.key;
//                 return Container(
//                   width: 8.0,
//                   height: 8.0,
//                   margin: const EdgeInsets.symmetric(horizontal: 4.0),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(4.0),
//                     color: isSelected
//                         ? const Color(0xFF2F3897)
//                         : Colors.grey.shade300,
//                   ),
//                 );
//               }).toList(),
//             );
//           },
//         ),
//       ],
//     );
//   }
// }
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';

import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../widget/containerWidget.dart';



// class HotCoolDispenserLC extends StatelessWidget {
//   const HotCoolDispenserLC({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor:whiteFFFF,
//         appBar: AppBar(
//           title: Text_Widget(text: "Hot & Cool Dispenser", fontSize: 18,fontweight: FontWeight.w500),
//           centerTitle: true,
//           backgroundColor: const Color(0xFFF9F9F9),
//           // backgroundColor: greyF9F9,
//           leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
//           elevation: 0,
//         ),
//         body:
//         Stack(
//           children: [
//             // Scrollable Content
//             SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 10),
//               child: Column(
//                 children: [
//                   sizedBoxHT15,
//                   CustomCarousel(),
//                   sizedBoxHT15,
//                   // Price and Details Section
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Left Column
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "365 AED",
//                             style: const TextStyle(
//                               fontSize: 29,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.black,
//                             ),
//                           ),
//                           const SizedBox(height: 5),
//                           RichText(
//                             text: TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: "380 AED ",
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w400,
//                                     color: Colors.grey,
//                                     decoration: TextDecoration.lineThrough, // Adds line above the text
//                                   ),
//                                 ),
//                                 TextSpan(
//                                   text: "25% off",
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w400,
//                                     color: Colors.red, // Sets the color to red
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           RichText(
//                             text: TextSpan(
//                               text: "Hot & Cool Dispenser ",
//                               style: TextStyle(
//                                 color: Colors.black,  // Black color
//                                 fontSize: 16,          // Font size 16
//                                 fontWeight: FontWeight.w500,  // Font weight 500
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 5),
//                           RichText(
//                             text: TextSpan(
//                               text: "1.5Ltr X 12Psc",
//                               style: TextStyle(
//                                 color: Colors.grey,  // Grey color
//                                 fontSize: 13,         // Font size 13
//                                 fontWeight: FontWeight.w500,  // Font weight 500
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             height: height / 15,
//                             width: width / 2.1,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(26),
//                               border: Border.all(color: const Color(0xFFEBEBEB)),
//                               boxShadow: const [
//                                 BoxShadow(
//                                   color: Color(0x1F000000),
//                                   offset: Offset(0, -1),
//                                   blurRadius: 16.6,
//                                 ),
//                               ],
//                             ),
//                             child: Center(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                                 children: [
//                                   const Padding(
//                                     padding: EdgeInsets.only(left: 13),
//                                     child: Text(
//                                       "Quantity",
//                                       style: TextStyle(
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w500,
//                                         color: Colors.black,
//                                       ),
//                                     ),
//                                   ),
//                                   Consumer<LogInController>(
//                                       builder: (context,custController,child) {
//                                         return Row(
//                                           children: [
//                                             GestureDetector(
//                                               onTap: () {
//                                                 custController.decrement();
//                                               },
//                                               child: Container(
//                                                 height:25,
//                                                 width:25 ,
//                                                 decoration: BoxDecoration(
//                                                     color: blue8ED0,
//                                                     borderRadius: BorderRadius.circular(20)
//                                                 ),
//                                                 child: Center(child: Icon(Icons.remove, color: Colors.white)),
//
//                                               ),
//                                             ),
//                                             SizedBox(width: 10),
//                                             Text(
//                                               "${custController.quantity}",
//                                               style: TextStyle(
//                                                 fontSize: 16,
//                                                 fontWeight: FontWeight.w500,
//                                               ),
//                                             ),
//                                             SizedBox(width: 10),
//                                             GestureDetector(
//                                               onTap: () {
//                                                 custController.increment();
//                                               },
//                                               child: Container(
//                                                 height:25,
//                                                 width:25 ,
//                                                 decoration: BoxDecoration(
//                                                     color: blue8ED0,
//                                                     borderRadius: BorderRadius.circular(20)
//                                                 ),
//                                                 child: Center(child: Icon(Icons.add, color: Colors.white)),
//
//                                               ),
//                                             ),
//                                           ],
//                                         );
//                                       }
//                                   )
//
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   Text_Widget(
//                     text: "Enjoy the perfect temperature for every drink with our Hot and Cool Water Dispenser. Designed for convenience and efficiency, this dispenser offers:",
//                     fontSize: 12,
//                     fontweight: FontWeight.w400,
//                     color: Colors.black,
//                     textAlign: TextAlign.justify,
//                   ),
//                   sizedBoxHT20,
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Expanded(
//                         child: Container(
//                           height: 1,
//                           color: greyEDED,
//                         ),
//                       ),
//                       sizedBoxWT10,
//                       Text_Widget(
//                         text: "Similar Products",
//                         fontSize: 14,
//                         fontweight: FontWeight.w500,
//                         color: grey5454,
//                       ),
//                       sizedBoxWT10,
//                       Expanded(
//                         child: Container(
//                           height: 1,
//                           color: greyEDED,
//                         ),
//                       ),
//                     ],
//                   ),
//                   sizedBoxHT15,
//                   hot$CoolListWidgetSubApp(context),
//                   SizedBox(height: 15,)
//                 ],
//               ),
//             ),
//
//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               child:
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Adjust spacing between the containers
//                 children: [
//                   // Go to Cart Container
//                   Container(
//                     height: height / 14,
//                     width: width / 2.2,
//                     padding: const EdgeInsets.symmetric(horizontal: 30), // Padding inside the container
//                     decoration: BoxDecoration(
//                       color: whiteFFFF, // White background
//                       borderRadius: BorderRadius.circular(50), // Rounded corners
//                       border: Border.all(color: whiteFAFA, width: 2), // White border
//                     ),
//                     child: Center(
//                       child: Text_Widget( // Assuming Text_Widget exists and works properly
//                         text: 'Add to Cart',
//                         color: blue2C3F, // Blue text color
//                         fontSize: 16,
//                         fontweight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                   // Buy Now Container
//                   RoundedBlueButton(width: width/2, text: "Buy Now",onPressed: () {
//                     // callNext(PaymentPageSubApp(), context);
//                   },),
//
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class HotCoolDispenserLC extends StatelessWidget {
  const HotCoolDispenserLC({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteFFFF,
        appBar: AppBar(
          title: Text_Widget(
            text: "Hot & Cool Dispenser",
            fontSize: 18,
            fontweight: FontWeight.w500,
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFFF9F9F9),
          leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
          elevation: 0,
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sizedBoxHT15,
                  CustomCarousel(),
                  sizedBoxHT15,
                  Row(
                    children: [
                      Flexible(
                        flex: 1,
                        child: Column(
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
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "25% off",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "Hot & Cool Dispenser",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              "1.5Ltr X 12Psc",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 10),
                      Flexible(
                        flex: 1,
                        child: Container(
                          height: height / 15,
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
                            child: Consumer<LogInController>(
                              builder: (context, custController, child) {
                                return Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceAround,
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
                                          BorderRadius.circular(20),
                                        ),
                                        child: const Icon(Icons.remove,
                                            color: Colors.white),
                                      ),
                                    ),
                                    Text(
                                      "${custController.quantity}",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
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
                                          BorderRadius.circular(20),
                                        ),
                                        child: const Icon(Icons.add,
                                            color: Colors.white),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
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
                        child: Divider(color: greyEDED),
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
                        child: Divider(color: greyEDED),
                      ),
                    ],
                  ),
                  sizedBoxHT15,
                  hot$CoolListWidgetSubApp(context),
                  const SizedBox(height: 15),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Flexible(
                      flex: 1,
                      child: Container(
                        height: height / 14,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: whiteFAFA, width: 2),
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: 'Add to Cart',
                            color: blue2C3F,
                            fontSize: 16,
                            fontweight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Flexible(
                      flex: 1,
                      child: RoundedBlueButton(
                        width: double.infinity,
                        text: "Buy Now",
                        onPressed: () {
                          // callNext(PaymentPageSubApp(), context);
                        },
                      ),
                    ),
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
  "Riviere Tissue",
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
                      Text_Widget(text: bottleName[index],fontSize: 14,fontweight: FontWeight.w400,color: black1111,),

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
                          Text(
                            offer[index],
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: red3B30,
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
                              // Call payment page or any action.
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
