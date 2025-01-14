import 'dart:async';
import 'package:flutter/material.dart';

import 'addLocationScreen.dart';
import 'getOtpScreen.dart';
import 'otpScreen.dart';

class SplashscreenCustomerApp extends StatelessWidget {
  const SplashscreenCustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  Addlocationscreen()),
      );
    });

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white, // Set background color
        ),
        child: Center(
          child: Image.asset(
            'assets/gif/splashForCustomerApp.gif',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
