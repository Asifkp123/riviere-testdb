import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../../../Widgets/AlertBoxes/orderCancel_customerApp.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../Models/myOrdersModel.dart';
import '../../LoginCustomer/Views/Profile/PaymentDetailsCardWidget.dart';

class orderDetails_customerAppSub extends StatelessWidget {
  const orderDetails_customerAppSub({super.key,});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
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
          'Order Details',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: wt500,
            fontSize: width / 22.83,
          ),
        ),
        backgroundColor:Colors.grey.withOpacity(0.10),
      ),

      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Stack(
                  //   children: [
                  //     Column(
                  //       children: [
                  //
                  //         Center(
                  //           child: Image.asset(
                  //             'assets/hot_and_cool_dispenser.png', // Replace with your asset path
                  //             fit: BoxFit.contain,
                  //             scale: 3.5,
                  //           ),
                  //         ),
                  //
                  //         // Page Indicator
                  //         Padding(
                  //           padding: const EdgeInsets.only(bottom: 20.0),
                  //           child: Row(
                  //             mainAxisAlignment: MainAxisAlignment.center,
                  //             children: List.generate(4, (index) {
                  //               return Container(
                  //                 margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  //                 width: 10,
                  //                 height: 10,
                  //                 decoration: BoxDecoration(
                  //                   shape: BoxShape.circle,
                  //                   color: index == 3 ? Colors.blue : Colors.grey[300],
                  //                 ),
                  //               );
                  //             }),
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //     // Cancel Button
                  //     Positioned(
                  //       left: 250,
                  //       top: 23,
                  //       child: InkWell(
                  //         onTap: (){
                  //
                  //         },
                  //         child: Container(
                  //           height: height/18,
                  //           child: ElevatedButton(
                  //             style: ElevatedButton.styleFrom(
                  //               backgroundColor: Colors.white,
                  //               shape: RoundedRectangleBorder(
                  //                 borderRadius: BorderRadius.circular(20),
                  //               ),
                  //             ),
                  //             onPressed: () {
                  //               showDialog(
                  //                 context: context,
                  //                 builder: (BuildContext context) {
                  //                   // return AlertBox_ProcessCompleted();
                  //                   return orderCancel_customerApp();
                  //                 },
                  //               );
                  //             },
                  //             child: Text(
                  //               'Order Cancel',
                  //               style: TextStyle(
                  //                 color: Colors.red,
                  //                 fontWeight: FontWeight.bold,
                  //               ),
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // sizedBoxHT5,
                  // SizedBox(height: height/1.5,),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text_Widget(text: "350 AED", fontSize: font20,fontweight: wt700,color: black1111,),
                  ),
                  // Strikethrough value
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Text(
                          '380 AED',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: wt400,
                            color: grey9B9B,
                            decoration: TextDecoration.lineThrough,
                            decorationThickness: 1, // Thickness of the strikethrough line
                          ),
                        ),
                        sizedBoxWT5,
                        // New value
                        Text(
                          '25% off', // Example of a new discounted price
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: wt400,
                            color: redFF4200,
                          ),
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT15,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text_Widget(text: "Hot & Cool DIspenser", fontSize: font16,fontweight: wt500,color: black1111,),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text_Widget(text: "1.5Ltr X 12Psc", fontSize: font13,fontweight: wt500,color: grey9B9B,),
                  ),
                  sizedBoxHT8,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text_Widget(text: "Enjoy the perfect temperature for every drink with our Hot and Cool Water Dispenser. Designed for convenience and efficiency,this dispenser offers:", fontSize: font12,fontweight: wt400,color: black1111,),
                  ),
                  sizedBoxHT15,




                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: PaymentDetailsCardWidget(),
    );
  }
}
