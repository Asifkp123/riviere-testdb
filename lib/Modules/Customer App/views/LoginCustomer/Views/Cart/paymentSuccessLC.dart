import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../Constants/myColors.dart';
import 'orderPlacedLC.dart';
class PaymentSuccessLC extends StatelessWidget  {
  const PaymentSuccessLC({super.key});
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    Future.delayed(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => PaymentPlacedLC()),
      );
    });

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Stack(
            alignment: Alignment.center, // Aligns children in the center
            children: [
              // GIF at the bottom
              Image(
                  image: AssetImage("assets/gif/payment_Success.gif"),
                  height: height / 2.7
              ),
              // Texts layered above the GIF
              Positioned(
                top: height / 3.5, // Adjust position as needed
                child: Column(
                  children: [
                    Text_Widget(
                      text: "Payment Successful",
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                      color: blue2C3F,
                    ),
                    SizedBox(height: 8), // Space between texts
                    Text_Widget(
                      text: "Your transaction has been Completed",
                      fontSize: 13.5,
                      fontweight: FontWeight.w500,
                      color: grey,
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
}
