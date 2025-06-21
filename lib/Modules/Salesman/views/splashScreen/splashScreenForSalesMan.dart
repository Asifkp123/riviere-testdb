import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/loginScreen/loginScreenForDriver.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/controller/authProviderForSE.dart';
import '../../../SalesManager/controllers/authProviderForSalesManager.dart';
import '../../controllers/authProviderForSalesMan.dart';
import '../loginScreen/loginScreenForSalesMan.dart';

class SplashScreenForSalesMan extends StatefulWidget {
  const SplashScreenForSalesMan({super.key});

  @override
  _SplashScreenForSalesManState createState() =>
      _SplashScreenForSalesManState();
}

class _SplashScreenForSalesManState extends State<SplashScreenForSalesMan> {
  @override

  late SharedPreferences prefs;
  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
    // prefs.clear();
  }
  @override
  void initState() {
    super.initState();
    localDB();
    AuthProviderForSE authProviderForSE=Provider.of<AuthProviderForSE>(context,listen: false);
    authProviderForSE.lockApp();
    authProviderForSE.getAppVersion();
    AuthProviderForSalesMan authProviderForSalesMan=Provider.of<AuthProviderForSalesMan>(context,listen: false);
    Timer(const Duration(seconds: 4), ()  {
      authProviderForSalesMan.fixedOtpChecking();
      String? user = prefs.getString('SM_phoneNumber') ?? prefs.getString('phoneNumber');
      if (user == null) {
        callNextReplacement(const LoginScreenForSalesMan(), context);
      } else {
        authProviderForSalesMan.userAuthorizedForSalesMan(user, context);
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
