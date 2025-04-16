import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/Provider/authProviderForDriver.dart';
import 'package:riviere/Modules/Sales%20Executive/loginScreen.dart';
import 'package:riviere/Modules/Salesman/views/loginScreen/loginScreenForSalesMan.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Salesman/controllers/authProviderForSalesMan.dart';
import '../loginScreen/loginScreenForDriver.dart';
import '../navBarScreen_Driver/navBarScreen_Driver.dart';

class SplashScreenForDriver extends StatefulWidget {
  const SplashScreenForDriver({super.key});

  @override
  _SplashScreenForDriverState createState() => _SplashScreenForDriverState();
}

class _SplashScreenForDriverState extends State<SplashScreenForDriver> {
  @override
  void initState() {
    super.initState();
    AuthProviderForDriver authProvider =
        Provider.of<AuthProviderForDriver>(context, listen: false);
    AuthProviderForSalesMan authProviderForSalesMan=Provider.of<AuthProviderForSalesMan>(context,listen: false);

    Timer(Duration(seconds: 3), () async {
      final prefs = await SharedPreferences.getInstance();
      authProviderForSalesMan.fixedOtpChecking();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
      final phone = prefs.getString('staffPhoneNumber');
      authProvider.fixedOtpChecking();
      if (phone != null && phone.isNotEmpty&&isLoggedIn) {
        authProvider.userAuthorizedForDriver(phone, context);
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => LoginScreenForDriver(
                    addedById: '',
                    addedByName: '',
                    addedByPhone: '',
                  )),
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
