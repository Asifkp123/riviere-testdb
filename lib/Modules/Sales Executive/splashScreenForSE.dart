import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/loginScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Customer App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'controller/authProviderForSE.dart';

class SplashScreenForSE extends StatefulWidget {
  const SplashScreenForSE({super.key});

  @override
  _SplashScreenForSEState createState() => _SplashScreenForSEState();
}

class _SplashScreenForSEState extends State<SplashScreenForSE> {
  late SharedPreferences prefs;
  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
    prefs.clear();
  }

  @override
  void initState() {
    super.initState();

    localDB();

    AuthProviderForSE authProviderForSE=Provider.of<AuthProviderForSE>(context,listen: false);
    authProviderForSE.lockApp();
    authProviderForSE.getAppVersion();
    Timer(const Duration(seconds: 4), ()  {
      authProviderForSE.fixedOtpChecking();
      var user = prefs.getString("phoneNumber");
      if (user == null) {
        callNextReplacement(const LoginScreenForSEApp(), context);
      }else{
authProviderForSE.userAuthorizedForSE(user, context);
      }
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white, // Background color
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
        ));
  }
}
