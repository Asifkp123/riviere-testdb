import 'dart:async';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/loginScreen.dart';
import 'package:riviere/Modules/Salesman/views/loginScreen/loginScreenForSalesMan.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../loginScreen/loginScreenForDriver.dart';
import '../navBarScreen_Driver/navBarScreen_Driver.dart';

class SplashScreenForDriver extends StatefulWidget {
  @override
  _SplashScreenForDriverState createState() =>
      _SplashScreenForDriverState();
}

class _SplashScreenForDriverState extends State<SplashScreenForDriver> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(milliseconds: 5000), () async {
      final prefs = await SharedPreferences.getInstance();
      final phone = prefs.getString('staffPhoneNumber');

      if (phone != null && phone.isNotEmpty) {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => NavBarScreen_Driver(addedByName: '',addedById: '',addedByPhone: '',)),
        );
      } else {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreenForDriver()),
        );
      }
    });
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
