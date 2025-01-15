import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../Profile/invoice_subscriber.dart';
class PaymentSuccessfullSC extends StatelessWidget {
  const PaymentSuccessfullSC({super.key});

  @override
  Widget build(BuildContext context) {

    ///schedule navigation after 5 seconds
    SchedulerBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 5),() {
        callNextReplacement(InvoiceSubscriber(), context);
      },);
    },);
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
