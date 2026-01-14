import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/loginScreen/loginScreenForSalesManager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/controller/authProviderForSE.dart';
import '../../controllers/authProviderForSalesManager.dart';

class SplashScreenForSalesManager extends StatefulWidget {
  const SplashScreenForSalesManager({super.key});

  @override
  _SplashScreenForSalesManagerState createState() =>
      _SplashScreenForSalesManagerState();
}

class _SplashScreenForSalesManagerState extends State<SplashScreenForSalesManager> {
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
    AuthProviderForSalesManager authProviderForSM=Provider.of<AuthProviderForSalesManager>(context,listen: false);
    authProviderForSE.lockAppSalesManager();
    authProviderForSE.getAppVersion();
    authProviderForSM.fixedOtpChecking();
    // 🔹 Delay for 3 seconds then navigate
    Timer(const Duration(seconds: 2), () {
      var user = prefs.getString("phoneNumber");
      if (user == null) {
        callNextReplacement(LoginScreenForSalesManager(addedById: '',addedByName:'' ,addedByPhone:'' ,), context);
      }else{
        authProviderForSM.userAuthorizedForSalesManager(user, context);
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
