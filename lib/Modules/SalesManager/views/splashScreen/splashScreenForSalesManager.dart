import 'dart:async';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/SalesManager/views/loginScreen/loginScreenForSalesManager.dart';

class SplashScreenForSalesManager extends StatefulWidget {



  SplashScreenForSalesManager();

  @override
  _SplashScreenForSalesManagerState createState() =>
      _SplashScreenForSalesManagerState();
}

class _SplashScreenForSalesManagerState
    extends State<SplashScreenForSalesManager> {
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
        MaterialPageRoute(builder: (context) => LoginScreenForSalesManager()),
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
