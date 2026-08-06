import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/my_functions.dart';
import '../../Sales Executive/controller/authProviderForSE.dart';
import '../Controllers/authProviderForRiviere.dart';
import 'loginScreenForRiviere.dart';
import 'package:riviere/Services/firestore_logger.dart';


class SplashScreenForRiviere extends StatefulWidget {
  const SplashScreenForRiviere({super.key});


  @override
  _SplashScreenForRiviereState createState() =>
      _SplashScreenForRiviereState();
}

class _SplashScreenForRiviereState extends State<SplashScreenForRiviere> {
  @override

  late SharedPreferences prefs;
  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
    // prefs.clear();
  }
  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'Riviere',
      screenName: 'Riviere Splash Screen',
    );
    localDB();
    AuthProviderForSE authProviderForSE=Provider.of<AuthProviderForSE>(context,listen: false);
    authProviderForSE.lockAppRiviere();
    authProviderForSE.getAppVersion();
    AuthProviderForRiviere authProviderForRiviere=Provider.of<AuthProviderForRiviere>(context,listen: false);
    authProviderForRiviere.fixedOtpChecking();
    Timer(const Duration(seconds: 2), ()  {
      if (!mounted) return;
      // String? user = prefs.getString('SM_phoneNumber') ?? prefs.getString('phoneNumber');
      authProviderForRiviere.clearPrefsExcept('commonPhoneNumber');
      String? user = prefs.getString('commonPhoneNumber') ?? prefs.getString('phoneNumber');
      if (user == null) {
        callNextReplacement(const LoginScreenForRiviere(), context);
      } else {
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? user,
          userName: prefs.getString('userName'),
          userRole: 'Riviere',
          route: prefs.getString('route'),
          jobRole: prefs.getString('job_role'),
          region: prefs.getString('region'),
          deviceInfo: 'Mobile',
        );
        authProviderForRiviere.authorizeStaffByRole(user, context);
      }

    }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
        ));
  }
}
