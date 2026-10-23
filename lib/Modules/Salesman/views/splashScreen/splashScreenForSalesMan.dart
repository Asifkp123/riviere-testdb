import 'dart:async';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/loginScreen/loginScreenForDriver.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/controller/authProviderForSE.dart';
import '../../../SalesManager/controllers/authProviderForSalesManager.dart';
import '../../controllers/authProviderForSalesMan.dart';
import 'package:riviere/Services/firestore_logger.dart';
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
    FirestoreLogger.I.setLocalContext(
      moduleName: 'Salesman',
      screenName: 'Salesman Splash Screen',
    );
    localDB();
    AuthProviderForSE authProviderForSE=Provider.of<AuthProviderForSE>(context,listen: false);
    // authProviderForSE.lockAppRiviere();
    authProviderForSE.lockAppSalesMan();
    authProviderForSE.getAppVersion();
    AuthProviderForSalesMan authProviderForSalesMan=Provider.of<AuthProviderForSalesMan>(context,listen: false);
    authProviderForSalesMan.fixedOtpChecking();
    Timer(const Duration(seconds: 2), ()  {
      // String? user = prefs.getString('SM_phoneNumber') ?? prefs.getString('phoneNumber');
      authProviderForSalesMan.clearPrefsExcept('commonPhoneNumber');
      String? user = prefs.getString('commonPhoneNumber') ?? prefs.getString('phoneNumber');
      if (user == null) {
        callNextReplacement(const LoginScreenForSalesMan(), context);
      } else {
        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? user,
          userName: prefs.getString('userName'),
          userRole: 'Salesman',
          route: prefs.getString('route'),
          jobRole: prefs.getString('job_role'),
          region: prefs.getString('region'),
          deviceInfo: 'Mobile',
        );
        authProviderForSalesMan.userAuthorizedForSalesMan(user, context);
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

// class SplashScreenForSalesMan extends StatefulWidget {
//   const SplashScreenForSalesMan({super.key});
//
//   @override
//   _SplashScreenForSalesManState createState() => _SplashScreenForSalesManState();
// }
//
// class _SplashScreenForSalesManState extends State<SplashScreenForSalesMan> {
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
//     _splashTimer = Timer(Duration(seconds: 5), () {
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
//       AuthProviderForSalesMan authProviderForSalesMan = Provider.of(context, listen: false);
//
//       // Basic app setup operations
//       authProviderForSE.lockApp();
//       authProviderForSE.getAppVersion();
//       authProviderForSalesMan.fixedOtpChecking();
//
//       String? phoneNumber = prefs!.getString('SM_phoneNumber') ?? prefs!.getString('phoneNumber');
//       String? userId = prefs!.getString('userId');
//       String? userName = prefs!.getString('userName');
//       String? region = prefs!.getString('region');
//       String? regionId = prefs!.getString('regionId');
//       String? route = prefs!.getString('route');
//       List<String>? routeId = prefs!.getStringList('routeId');
//
//       if (phoneNumber != null &&
//           userId != null &&
//           userName != null &&
//           region != null &&
//           regionId != null &&
//           route != null &&
//           routeId != null && routeId.isNotEmpty) {
//
//         print("User is logged in - Direct navigation to home");
//
//         _navigateToHomeDirectly(
//           userId: userId,
//           userName: userName,
//           userPhone: phoneNumber,
//           region: region,
//           regionId: regionId,
//           route: route,
//           routeId: routeId.first,
//         );
//
//         _performBackgroundOperations(authProviderForSalesMan, phoneNumber);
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
//     required String route,
//     required String routeId,
//   }) {
//     if (mounted) {
//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(
//           builder: (context) => NavBarScreenForSaleMan(
//             userId: userId,
//             userName: userName,
//             userPhone: userPhone,
//             region: region,
//             regionId: regionId,
//             route: route,
//             userDesignation: "", // Will be updated in background
//             routeId: routeId,
//           ),
//         ),
//             (route) => false,
//       );
//     }
//   }
//
//   void _performBackgroundOperations(AuthProviderForSalesMan authProvider, String phoneNumber) {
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
//           builder: (context) => LoginScreenForSalesMan(),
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
