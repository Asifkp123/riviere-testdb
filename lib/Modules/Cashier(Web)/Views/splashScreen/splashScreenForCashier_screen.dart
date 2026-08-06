import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../Controllers/authProviderForCashier.dart';
import '../LoginScreen/loginScreenForCashier.dart';
import 'package:riviere/Services/firestore_logger.dart';

class SplashScreenForCashier extends StatefulWidget {
  const SplashScreenForCashier({super.key});

  @override
  State<SplashScreenForCashier> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreenForCashier> {
  late SharedPreferences prefs;


  @override
  void initState() {
    localDB();
    // TODO: implement initState
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'CashierWeb',
      screenName: 'Cashier Splash Screen',
    );

    Timer(const Duration(seconds: 4), ()  {
      AuthProviderForCashier authProForCashier=Provider.of<AuthProviderForCashier>(context,listen: false);
       authProForCashier.fixedOtpChecking();
      var user = prefs.getString("phoneNumber");
      if (user == null) {
        authProForCashier.notifyOtpSendValue(false);
        callNextReplacement(const LoginScreenForCashier(), context);
      }else{
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? user,
          userName: prefs.getString('userName'),
          userRole: 'Cashier',
          jobRole: prefs.getString('job_role'),
          region: prefs.getString('region'),
          deviceInfo: 'Web Browser',
        );
        authProForCashier.  userAuthorizedForCashier(user, context);
      }
    });
  }
  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();

  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Center(
        child: Image.asset("assets/images/imagesplash.png",scale: 5,),
      ),
    );
  }
}
