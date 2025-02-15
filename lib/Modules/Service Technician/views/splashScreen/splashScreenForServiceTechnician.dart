import 'dart:async';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Service%20Technician/views/loginScreen/loginScreenForServiceTechnician.dart';

class SplashScreenForServiceTechnician extends StatefulWidget {
  @override
  _SplashScreenForServiceTechnicianState createState() =>
      _SplashScreenForServiceTechnicianState();
}

class _SplashScreenForServiceTechnicianState extends State<SplashScreenForServiceTechnician> {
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
        MaterialPageRoute(builder: (context) => LoginScreenForServiceTechnician()),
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
