import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

class SubscriptionPendingPageGuestApp extends StatelessWidget {
  const SubscriptionPendingPageGuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: height * 0.1),
          Center(
            child: Image.asset(
              'assets/watterman.png',
              width: width * 0.8,
              height: height * 0.3,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: height * 0.01),
          Text(
            'Subscription Pending',
            style: GoogleFonts.poppins(
              fontSize: width / 20,
              fontWeight: FontWeight.w600,
              color: blue3F9D,
            ),
          ),
          SizedBox(height: height * 0.01),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.1),
            child: Text(
              'Your Subscription request has been successfully\n'
                  ' completed. Our sales representative will contact\n'
                  ' you soon. After the back end team verification,\n'
                  'the delivery day & route as well as sales man\n'
                  ' contact details will be shown.',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.black54,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
