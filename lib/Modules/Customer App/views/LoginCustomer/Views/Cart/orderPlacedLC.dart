import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/Cart/cartpage.dart';

import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class PaymentPlacedLC extends StatelessWidget {
  const PaymentPlacedLC({super.key});
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    Future.delayed(Duration(seconds: 4), () {
      back(context);
      back(context);
      back(context);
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
                      text: "Order Placed",
                      fontSize: 18,
                      fontweight: FontWeight.w600,
                      color: blue2C3F,
                    ),
                    SizedBox(height: 8), // Space between texts
                    Text_Widget(
                      text: "Your 0rder has been successfully placed",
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
