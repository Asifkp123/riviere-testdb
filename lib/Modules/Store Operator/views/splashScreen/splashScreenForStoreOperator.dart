
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/loginScreen/loginScreenForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../Sales Executive/controller/authProviderForSE.dart';
import 'package:riviere/Services/firestore_logger.dart';

// class SplashScreenForStoreOperator extends StatefulWidget {
//   @override
//   _SplashScreenForStoreOperatorState createState() =>
//       _SplashScreenForStoreOperatorState();
// }
//
// class _SplashScreenForStoreOperatorState extends State {
//   late SharedPreferences prefs;
//
//   Future<void> localDB() async {
//     prefs = await SharedPreferences.getInstance();
//     // prefs.clear();
//     print("jnfefnuuwefhuefhu");
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     localDB();
//     checkLoginState();
//   }
//
//   Future<void> checkLoginState() async {
//
//     AuthProviderForStoreOperator authProviderForStoreOperator =
//         Provider.of(context, listen: false);
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     authProviderForStoreOperator.fixedOtpChecking();
//     bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
//     String? operatorPhone = prefs.getString('operatorPhoneNumber');
//     String? operatorId = prefs.getString('operatorId');
//     String? operatorName = prefs.getString('operatorName');
//
//     if (isLoggedIn &&
//         operatorPhone != null &&
//         operatorName != null &&
//         operatorId != null) {
//       print("wniudwidnuiwiunu ");
//       // Navigate to the home screen
//       authProviderForStoreOperator.userAuthorizedForStoreOperator(
//           operatorPhone, context);
//     } else {
// print("smfimmiemiueni ");
//       // Navigate to the login screen
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => LoginScreenForStoreOperator(
//             addedById: '',
//             addedByName: '',
//             addedByPhone: '',
//           ),
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         backgroundColor: Colors.white,
//         body: Container(
//           width: double.infinity,
//           height: double.infinity,
//           decoration: const BoxDecoration(
//               image: DecorationImage(
//                   image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
//         ));
//   }
// }


class SplashScreenForStoreOperator extends StatefulWidget {
  @override
  _SplashScreenForStoreOperatorState createState() =>
      _SplashScreenForStoreOperatorState();
}

class _SplashScreenForStoreOperatorState extends State<SplashScreenForStoreOperator> {
  late SharedPreferences prefs;

  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
    // prefs.clear();
  }

  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'StoreOperator',
      screenName: 'Store Operator Splash Screen',
    );
    initializeApp();
  }

  Future<void> initializeApp() async {
    await localDB();
    checkLoginState();
  }

  Future<void> checkLoginState() async {
    AuthProviderForStoreOperator authProviderForStoreOperator =
    Provider.of<AuthProviderForStoreOperator>(context, listen: false);
    AuthProviderForSE authProviderForSE=Provider.of<AuthProviderForSE>(context,listen: false);
    authProviderForSE.getAppVersion();
    authProviderForSE.lockAppOperator();
    authProviderForStoreOperator.fixedOtpChecking();

    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    String? operatorPhone = prefs.getString('operatorPhoneNumber');
    String? operatorId = prefs.getString('operatorId');
    String? operatorName = prefs.getString('operatorName');

    if (isLoggedIn &&
        operatorPhone != null &&
        operatorName != null &&
        operatorId != null) {
      FirestoreLogger.I.setGlobalContext(
        userId: operatorPhone,
        userName: operatorName,
        userRole: 'Store Operator',
        region: prefs.getString('operatorRegion'),
        deviceInfo: 'Mobile',
      );
      authProviderForStoreOperator.userAuthorizedForStoreOperator(
          operatorPhone, context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreenForStoreOperator(
            addedById: '',
            addedByName: '',
            addedByPhone: '',
          ),
        ),
      );
    }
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
                  image: AssetImage('assets/splashScreenRiviera.webp'), fit: BoxFit.cover)),
        ));
  }
}
