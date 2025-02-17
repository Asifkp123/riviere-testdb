import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/loginScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';

class SplashScreenForSE extends StatefulWidget {
  @override
  _SplashScreenForSEState createState() => _SplashScreenForSEState();
}

class _SplashScreenForSEState extends State<SplashScreenForSE> {
  @override
  void initState() {
    super.initState();

    // 🔹 Delay for 3 seconds then navigate
    Timer(Duration(milliseconds: 5000), () {
      // User? user = FirebaseAuth.instance.currentUser;

      // if (user != null) {
      //   // 🔹 If user is logged in, go to Home Screen
      //   Navigator.pushReplacement(
      //     context,
      //     MaterialPageRoute(builder: (context) => BottomNavigation()),
      //   );
      // } else {
      //   // 🔹 If user is not logged in, go to Login Screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreenForSEApp()),
        );
      }
   // }
    
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white, // Background color
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
        ));
  }
}
