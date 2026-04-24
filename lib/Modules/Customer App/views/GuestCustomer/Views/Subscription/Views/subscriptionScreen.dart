// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:riviere/Modules/Customer%20App/widget/containerWidget.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// import '../../../../../../../../Constants/SizedBox.dart';
// import '../../../../../../../../Constants/myColors.dart';
// class SubscriptionScreen extends StatelessWidget {
//   const SubscriptionScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//
//       backgroundColor: blueDDF3,
//       appBar: AppBar(
//         title: Text_Widget(text: "Subscription", fontSize: 18, fontweight: FontWeight.w500,color: whiteFFFF,),
//         centerTitle: true,
//         backgroundColor: transparent,
//         leading: const Icon(Icons.arrow_back_ios, color: whiteFFFF),
//         elevation: 0,
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 25),
//             child: Column(crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text_Widget(text:'5 Gallon Bottles',fontSize: 68, fontweight: FontWeight.w800,color: whiteFFFF,),
//                 Text_Widget(text:'6.5 AED',fontSize: 55, fontweight: FontWeight.w500,color: whiteFFFF,),
//
//                 RichText(
//                   text: TextSpan(
//                     children: [
//                       TextSpan(
//                         text: "7 AED", // The price text
//                         style: TextStyle(
//                             fontSize: 25,
//                             fontWeight: FontWeight.w800,
//                             color: black1111, // Black color for the actual price
//                             fontFamily: GoogleFonts.poppins().fontFamily,
//                             decoration: TextDecoration.lineThrough
//                         ),
//                       ),
//                       TextSpan(
//                         text: "\n10% off", // Discount text
//                         style: TextStyle(
//                           fontSize: 34,
//                           fontWeight: FontWeight.w700,
//                           color: Color(0xffFBFF00), // Yellow color for the discount
//                           fontFamily: GoogleFonts.poppins().fontFamily,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: height/8,),
//                 Padding(
//                   padding: const EdgeInsets.only(left: 10),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: const [
//                       BulletPoint(text: 'Unique Quality Of Minerals'),
//                       BulletPoint(text: 'BPA Free Bottles'),
//                       BulletPoint(text: 'Low Sodium'),
//                       BulletPoint(text: 'BPA Free Bottles'),
//                       BulletPoint(text: 'Free Home Delivery'),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           Spacer(),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: RoundedButton( width: width, text: "Subscribe Now"),
//           )
//         ],
//       ),
//     );
//   }
// }
// class BulletPoint extends StatelessWidget {
//   final String text;
//
//   const BulletPoint({Key? key, required this.text}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//
//           Padding(
//             padding: const EdgeInsets.only(top: 5.0), // Adjust the bullet's position
//             child: const Icon(
//               Icons.circle,
//               size: 8,
//               color: Color(0xffFFF04D),
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Text_Widget(text: text,
//                 fontSize: 12,fontweight:  FontWeight.w300,color: whiteFFFF,
//               ),
//
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Subscription/Views/subscribeNowScreen.dart';
import 'package:riviere/Modules/Customer%20App/widget/containerWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../../Constants/myColors.dart';
import '../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../Login Screen/registrationScreen.dart';
class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: blueDDF3,
      appBar: AppBar(
        title: Text_Widget(text: "Subscription", fontSize: 18, fontweight: FontWeight.w500,color: whiteFFFF,),
        centerTitle: true,
        backgroundColor: transparent,
        leading: const Icon(Icons.arrow_back_ios, color: whiteFFFF,size: 18,),
        elevation: 0,
      ),
      body: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/images/subcription.png"),fit: BoxFit.fill)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height/10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sizedBoxHT20,
                  // Text("5 Gallon Bottles",style: TextStyle(height: 2,fontSize: 60, fontWeight: FontWeight.w800,color: whiteFFFF,letterSpacing: 2),),

                  FittedBox(child: Text_Widget(text:'5 Gallon \nBottles',fontSize: width/6.50, fontweight: FontWeight.w800,color: whiteFFFF,)),
                  FittedBox(child: Text_Widget(text:'6.5 AED',fontSize: width/9, fontweight: FontWeight.w500,color: whiteFFFF,)),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "7 AED", // The price text
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: black1111, // Black color for the actual price
                              fontFamily: GoogleFonts.poppins().fontFamily,
                              decoration: TextDecoration.lineThrough
                          ),
                        ),
                        TextSpan(
                          text: "\n10% off", // Discount text
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                            color: Color(0xffFBFF00), // Yellow color for the discount
                            fontFamily: GoogleFonts.poppins().fontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height/9,),
                  Container(
                    width: width/2.10,
                    child: FittedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:  [
                          BulletPoint(text: 'Unique Quality Of Minerals'),
                          SizedBox(height:height/50.45,),
                          BulletPoint(text: 'BPA Free Bottles'),
                          SizedBox(height:height/50.45,),
                          BulletPoint(text: 'Low Sodium'),
                          SizedBox(height:height/50.45,),
                          BulletPoint(text: 'BPA Free Bottles'),
                          SizedBox(height:height/50.45,),
                          BulletPoint(text: 'Free Home Delivery'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Spacer(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Consumer<CustomerProvider>(
                  builder: (context,custPro,_) {
                  return InkWell(
                    onTap: () {
                      custPro.getAllRegions();
                      callNext(RegistrationscreenForCA(from: '',), context);
                    },
                      child: FittedBox(child: RoundedBlueButton( width: width, text: "Subscribe Now")));
                }
              ),
            )
          ],
        ),
      ),
    );
  }
}
class BulletPoint extends StatelessWidget {
  final String text;

  const BulletPoint({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Padding(
            padding: const EdgeInsets.only(top: 5.0), // Adjust the bullet's position
            child: const Icon(
              Icons.circle,
              size: 33  ,
              color: Color(0xffFFF04D),
            ),
          ),
          const SizedBox(width: 8),
          Text_Widget(text: text,
            fontSize: width/10.56,fontweight:  FontWeight.w300,color: whiteFFFF,
          ),
        ],
      ),
    );
  }
}