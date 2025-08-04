
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/loginScreen/loginScreenForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';

import 'package:shared_preferences/shared_preferences.dart';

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
//
//       // Navigate to the home screen
//       authProviderForStoreOperator.userAuthorizedForStoreOperator(
//           operatorPhone, context);
//     } else {
//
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
  _SplashScreenForStoreOperatorState createState() => _SplashScreenForStoreOperatorState();
}

class _SplashScreenForStoreOperatorState extends State<SplashScreenForStoreOperator> {
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    // Remove delay - start immediately
    _initializeAndCheck();
  }

  Future<void> _initializeAndCheck() async {
    try {
      // Load SharedPreferences faster
      prefs = await SharedPreferences.getInstance();

      // Start login check immediately - no delay
      await checkLoginState();
    } catch (e) {
      print('Error in initialization: $e');
      // If error, go to login screen
      _navigateToLogin();
    }
  }

  Future<void> checkLoginState() async {
    try {
      AuthProviderForStoreOperator authProviderForStoreOperator =
      Provider.of(context, listen: false);

      final futures = await Future.wait([
        Future.value(prefs.getBool('isLoggedIn') ?? false),
        Future.value(prefs.getString('operatorPhoneNumber')),
        Future.value(prefs.getString('operatorId')),
        Future.value(prefs.getString('operatorName')),
      ]);

      bool isLoggedIn = futures[0] as bool;
      String? operatorPhone = futures[1] as String?;
      String? operatorId = futures[2] as String?;
      String? operatorName = futures[3] as String?;

      if (isLoggedIn &&
          operatorPhone != null &&
          operatorName != null &&
          operatorId != null) {

        // Call fixedOtpChecking in parallel
        authProviderForStoreOperator.fixedOtpChecking();

        // Navigate to home immediately
        authProviderForStoreOperator.userAuthorizedForStoreOperator(
            operatorPhone, context);
      } else {
        _navigateToLogin();
      }
    } catch (e) {
      print('Error checking login state: $e');
      _navigateToLogin();
    }
  }

  void _navigateToLogin() {
    if (mounted) {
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
            image: AssetImage('assets/splash.gif'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}