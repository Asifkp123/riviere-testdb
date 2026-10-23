import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/loginScreen/loginScreenForSalesManager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/controller/authProviderForSE.dart';
import '../../controllers/authProviderForSalesManager.dart';
import 'package:riviere/Services/firestore_logger.dart';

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
    FirestoreLogger.I.setLocalContext(
      moduleName: 'SalesManager',
      screenName: 'SalesManager Splash Screen',
    );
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
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? user,
          userName: prefs.getString('userName'),
          userRole: 'Sales Manager',
          jobRole: prefs.getString('job_role'),
          region: prefs.getString('region'),
          deviceInfo: 'Mobile',
        );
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
                  image: AssetImage('assets/splashScreenRiviera.webp'), fit: BoxFit.cover)),
        ));
  }
}
