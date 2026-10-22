import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../Constants/myColors.dart';
class PaymentFailScreen extends StatelessWidget {
  const PaymentFailScreen({super.key});

  @override

  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Stack(
            alignment: Alignment.center, // Aligns children in the center
            children: [
              // GIF at the bottom
              Image(
                image: AssetImage("assets/gif/payment_Fail-ezgif.com-gif-to-webp-converter.webp"),
                height: height / 2.7,
              ),
              // Texts layered above the GIF
              Positioned(
                top: height / 3.5, // Adjust position as needed
                child: Column(
                  children: [
                    Text_Widget(
                      text: "Payment Failed",
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                      color: red3B30,
                    ),
                    SizedBox(height: 8), // Space between texts
                    Text_Widget(
                      text: "Your transaction has been Failed",
                      fontSize: 14,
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
