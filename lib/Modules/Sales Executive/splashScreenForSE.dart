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
import 'package:riviere/Services/firestore_logger.dart';

class SplashScreenForSE extends StatefulWidget {
  const SplashScreenForSE({super.key});
  @override
  _SplashScreenForSEState createState() => _SplashScreenForSEState();
}

class _SplashScreenForSEState extends State<SplashScreenForSE> {
  late SharedPreferences prefs;
  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
    // prefs.clear();
  }

  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'SalesExecutive',
      screenName: 'SE Splash Screen',
    );

    localDB();

    AuthProviderForSE authProviderForSE=Provider.of<AuthProviderForSE>(context,listen: false);
    authProviderForSE.lockAppExecutive();
    authProviderForSE.getAppVersion();
    authProviderForSE.fixedOtpChecking();
    Timer(const Duration(seconds: 2), ()  {
      var user = prefs.getString("phoneNumber");
      if (user == null) {
        callNextReplacement(const LoginScreenForSEApp(), context);
      }else{
      FirestoreLogger.I.setGlobalContext(
        userId: prefs.getString('userId') ?? user,
        userName: prefs.getString('userName'),
        userRole: 'Sales Executive',
        route: prefs.getString('route'),
        jobRole: prefs.getString('job_role'),
        region: prefs.getString('region'),
        deviceInfo: 'Mobile',
      );
      authProviderForSE.userAuthorizedForSE(user, context);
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
                  image: AssetImage('assets/splashScreenRiviera.webp'), fit: BoxFit.cover)),
        ));
  }
}

// class SplashScreenForSE extends StatefulWidget {
//   const SplashScreenForSE({super.key});
//
//   @override
//   _SplashScreenForSEState createState() => _SplashScreenForSEState();
// }
//
// class _SplashScreenForSEState extends State<SplashScreenForSE> {
//   SharedPreferences? prefs;
//   Timer? _splashTimer;
//
//   @override
//   void initState() {
//     super.initState();
//     _startSplashTimer();
//     _preloadSharedPreferences();
//   }
//
//   void _startSplashTimer() {
//     _splashTimer = Timer(Duration(seconds: 4), () {
//       _handleNavigation();
//     });
//   }
//
//   Future<void> _preloadSharedPreferences() async {
//     try {
//       prefs = await SharedPreferences.getInstance();
//     } catch (e) {
//       print('Error loading SharedPreferences: $e');
//     }
//   }
//
//   Future<void> _handleNavigation() async {
//     try {
//       if (prefs == null) {
//         prefs = await SharedPreferences.getInstance();
//       }
//
//       await _checkLoginStateAndNavigate();
//     } catch (e) {
//       print('Error in navigation: $e');
//       _navigateToLogin();
//     }
//   }
//
//   Future<void> _checkLoginStateAndNavigate() async {
//     try {
//       AuthProviderForSE authProviderForSE = Provider.of(context, listen: false);
//
//       // Basic app setup operations
//       authProviderForSE.lockApp();
//       authProviderForSE.getAppVersion();
//       authProviderForSE.fixedOtpChecking();
//
//       String? phoneNumber = prefs!.getString('phoneNumber');
//       String? userId = prefs!.getString('userId');
//       String? userName = prefs!.getString('userName');
//       String? userPhone = prefs!.getString('phoneNumber');
//       String? region = prefs!.getString('region');
//       String? regionId = prefs!.getString('regionId');
//
//       if (phoneNumber != null &&
//           userId != null &&
//           userName != null &&
//           region != null &&
//           regionId != null) {
//
//         print("User is logged in - Direct navigation to home");
//
//         _navigateToHomeDirectly(
//           userId: userId,
//           userName: userName,
//           userPhone: userPhone ?? '',
//           region: region,
//           regionId: regionId,
//         );
//
//         _performBackgroundOperations(authProviderForSE, phoneNumber);
//
//       } else {
//         print("User not logged in - Going to login screen");
//         _navigateToLogin();
//       }
//     } catch (e) {
//       print('Error checking login state: $e');
//       _navigateToLogin();
//     }
//   }
//
//   void _navigateToHomeDirectly({
//     required String userId,
//     required String userName,
//     required String userPhone,
//     required String region,
//     required String regionId,
//   }) {
//     if (mounted) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => BottomNavigation(
//             userId: userId,
//             userName: userName,
//             userPhone: userPhone,
//             region: region,
//             regionId: regionId,
//           ),
//         ),
//       );
//     }
//   }
//
//   void _performBackgroundOperations(AuthProviderForSE authProvider, String phoneNumber) {
//     print("_performBackgroundOperations called with phone: $phoneNumber");
//
//     final safeContext = Navigator.of(context).overlay!.context;
//
//     Future.delayed(Duration(milliseconds: 500), () async {
//       try {
//         print("Starting background data refresh...");
//         await authProvider.refreshUserDataInBackground(phoneNumber, safeContext);
//         print("Background operations completed successfully");
//       } catch (e) {
//         print('Background operations failed: $e');
//       }
//     });
//   }
//
//   void _navigateToLogin() {
//     if (mounted) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => LoginScreenForSEApp(),
//         ),
//       );
//     }
//   }
//
//   @override
//   void dispose() {
//     _splashTimer?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage('assets/splash.gif'),
//             fit: BoxFit.cover,
//           ),
//         ),
//       ),
//     );
//   }
// }