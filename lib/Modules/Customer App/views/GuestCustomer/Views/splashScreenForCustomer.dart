import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/loginScreen/loginScreenForSalesManager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Constants/my_functions.dart';
import '../../Login Screen/addLocationScreen.dart';
import '../../LoginCustomer/Views/LoginCustomerController/LogInController.dart';



class SplashScreenForCustomerApp extends StatefulWidget {
  const SplashScreenForCustomerApp({super.key});

  @override
  _SplashScreenForCustomerAppState createState() =>
      _SplashScreenForCustomerAppState();
}

class _SplashScreenForCustomerAppState extends State<SplashScreenForCustomerApp> {
  late SharedPreferences prefs;
  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
    // prefs.clear();
  }

  @override
  void initState() {
    super.initState();
    localDB();
    LoginProvider loginPro=Provider.of<LoginProvider>(context,listen: false);
    loginPro.lockApp();
    loginPro.getAppVersion();
    loginPro.fixedOtpChecking();
    Timer(const Duration(seconds: 3), () {
      var customerId = prefs.getString("customerId");
      var customerPhone = prefs.getString("customerPhone");
      if (customerId == null) {
        callNextReplacement(Addlocationscreen(), context);
      }else{
        loginPro.userAuthorized(customerPhone, context);
      }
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
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
        ));
  }
}
