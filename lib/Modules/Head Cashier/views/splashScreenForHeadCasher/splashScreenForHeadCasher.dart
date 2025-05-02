import 'dart:async';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../DashboardScreen/homeScreenForHeadCashier.dart';
import '../LoginScreen/loginScreenForHC.dart';

class SplashScreenForHeadCashier extends StatefulWidget {
  const SplashScreenForHeadCashier({super.key});

  @override
  State<SplashScreenForHeadCashier> createState() =>
      _SplashScreenForStoreManagerState();
}

class _SplashScreenForStoreManagerState
    extends State<SplashScreenForHeadCashier> {
  late SharedPreferences prefs;
  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
    // prefs.clear();
  }

  @override
  void initState() {
    super.initState();
    localDB();
  }

  Future<void> _checkLoginStatus() async {

    await Future.delayed(Duration(seconds: 2));


    prefs = await SharedPreferences.getInstance();

    String? savedPhone = prefs.getString('staffPhoneNumber');
    String? savedRegionId = prefs.getString('staffRegionId');

    if (savedPhone != null &&
        savedPhone.isNotEmpty &&
        savedRegionId != null &&
        savedRegionId.isNotEmpty) {

      pushAndRemoveUntil(HomeScreenForHeadCashier(), context);
    } else {

      pushAndRemoveUntil(LoginScreenForHC(), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Center(
        child: Image.asset(
          "assets/images/imagesplash.png",
          scale: 5,
        ),
      ),
    );
  }
}
