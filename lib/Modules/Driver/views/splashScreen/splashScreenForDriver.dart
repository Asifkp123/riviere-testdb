// import 'dart:async';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Modules/Driver/Provider/authProviderForDriver.dart';
// import 'package:riviere/Modules/Sales%20Executive/loginScreen.dart';
// import 'package:riviere/Modules/Salesman/views/loginScreen/loginScreenForSalesMan.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../../Salesman/controllers/authProviderForSalesMan.dart';
// import '../loginScreen/loginScreenForDriver.dart';
// import '../navBarScreen_Driver/navBarScreen_Driver.dart';
//
// class SplashScreenForDriver extends StatefulWidget {
//   const SplashScreenForDriver({super.key});
//
//   @override
//   _SplashScreenForDriverState createState() => _SplashScreenForDriverState();
// }
//
// class _SplashScreenForDriverState extends State<SplashScreenForDriver> {
//   @override
//   void initState() {
//     super.initState();
//     AuthProviderForDriver authProvider =
//         Provider.of<AuthProviderForDriver>(context, listen: false);
//     AuthProviderForSalesMan authProviderForSalesMan=Provider.of<AuthProviderForSalesMan>(context,listen: false);
//
//     Timer(Duration(seconds: 3), () async {
//       final prefs = await SharedPreferences.getInstance();
//       authProviderForSalesMan.fixedOtpChecking();
//     bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
//       final phone = prefs.getString('staffPhoneNumber');
//       authProvider.fixedOtpChecking();
//       if (phone != null && phone.isNotEmpty&&isLoggedIn) {
//         authProvider.userAuthorizedForDriver(phone, context);
//       } else {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//               builder: (context) => LoginScreenForDriver(
//                     addedById: '',
//                     addedByName: '',
//                     addedByPhone: '',
//                   )),
//         );
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         backgroundColor: Colors.white, // Background color
//         body: Container(
//           width: double.infinity,
//           height: double.infinity,
//           decoration: BoxDecoration(
//               image: DecorationImage(
//                   image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
//         ));
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Modules/Driver/Provider/authProviderForDriver.dart';
import 'package:riviere/Modules/Salesman/controllers/authProviderForSalesMan.dart';
import '../loginScreen/loginScreenForDriver.dart';
import '../navBarScreen_Driver/navBarScreen_Driver.dart'; // Import NavBarScreen

// class SplashScreenForDriver extends StatefulWidget {
//   const SplashScreenForDriver({super.key});
//
//   @override
//   _SplashScreenForDriverState createState() => _SplashScreenForDriverState();
// }
//
// class _SplashScreenForDriverState extends State<SplashScreenForDriver> {
//   @override
//   void initState() {
//     super.initState();
//
//     _initializeApp();
//   }
//
//   Future<void> _initializeApp() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       // Route1752476705863
//       // prefs.clear();
//       bool splashShown = prefs.getBool('splashShown') ?? false;
//       bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
//       final phone = prefs.getString('staffPhoneNumber');
//      // ssssssss
//       // Fixed OTP checking
//       AuthProviderForDriver authProvider =
//       Provider.of<AuthProviderForDriver>(context, listen: false);
//       AuthProviderForSalesMan authProviderForSalesMan = Provider.of<AuthProviderForSalesMan>(context, listen: false);
//
//       authProviderForSalesMan.fixedOtpChecking();
//       authProvider.fixedOtpChecking();
//
//
//       if (splashShown) {
//         _navigateToNextScreen(isLoggedIn, phone);
//         return;
//       }
//
//       await Future.delayed(Duration(seconds: 3));
//
//       await prefs.setBool('splashShown', true);
//
//
//       if (!mounted) return;
//
//       _navigateToNextScreen(isLoggedIn, phone);
//     } catch (e) {
//       print("Error in splash screen: $e");
//
//       if (mounted) {
//         Navigator.of(context).pushAndRemoveUntil(
//           MaterialPageRoute(
//             builder: (context) => const LoginScreenForDriver(
//               addedById: '',
//               addedByName: '',
//               addedByPhone: '',
//             ),
//           ),
//               (route) => false,
//         );
//       }
//     }
//   }
//
//
//   void _navigateToNextScreen(bool isLoggedIn, String? phone) {
//     AuthProviderForDriver authProvider = Provider.of<AuthProviderForDriver>(context, listen: false);
//     if (phone != null && phone.isNotEmpty && isLoggedIn) {
//       authProvider.userAuthorizedForDriver(phone,'DRIVER',context);
//       //   Navigator.of(context).pushAndRemoveUntil(
//       //     MaterialPageRoute(
//       //       builder: (context) => NavBarScreen_Driver(
//       //         userRouteNumber: '',
//       //         userName: '',
//       //         userId: '',
//       //         userPhone: phone,
//       //         userDesignation: '',
//       //         userRegion: '',
//       //         userRegionId: '',
//       //       ),
//       //     ),
//       //         (route) => false,
//       //   );
//     }
//     // }
//
//     else {
//       Navigator.of(context).pushAndRemoveUntil(
//         MaterialPageRoute(
//           builder: (context) => LoginScreenForDriver(
//             addedById: '',
//             addedByName: '',
//             addedByPhone: '',
//           ),
//         ),
//             (route) => false,
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage('assets/splash.gif'),
//             fit: BoxFit.cover,
//           ),
//         ),
//       ),
//     );
//   }
// }


class SplashScreenForDriver extends StatefulWidget {
  const SplashScreenForDriver({super.key});

  @override
  _SplashScreenForDriverState createState() => _SplashScreenForDriverState();
}

class _SplashScreenForDriverState extends State<SplashScreenForDriver> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Get all values in parallel
      final futures = await Future.wait([
        Future.value(prefs.getBool('splashShown') ?? false),
        Future.value(prefs.getBool('isLoggedIn') ?? false),
        Future.value(prefs.getString('staffPhoneNumber')),
      ]);

      bool splashShown = futures[0] as bool;
      bool isLoggedIn = futures[1] as bool;
      String? phone = futures[2] as String?;

      // Get providers
      AuthProviderForDriver authProvider =
      Provider.of<AuthProviderForDriver>(context, listen: false);
      AuthProviderForSalesMan authProviderForSalesMan =
      Provider.of<AuthProviderForSalesMan>(context, listen: false);

      // Do OTP checking in parallel (don't await)
      authProviderForSalesMan.fixedOtpChecking();
      authProvider.fixedOtpChecking();

      if (splashShown) {
        // If splash already shown, navigate immediately
        _navigateToNextScreen(isLoggedIn, phone);
        return;
      }

      // For first time, show splash for minimum time (500ms instead of 3 seconds)
      await Future.wait([
        Future.delayed(Duration(milliseconds: 500)), // Reduced from 3 seconds
        prefs.setBool('splashShown', true),
      ]);

      if (!mounted) return;

      _navigateToNextScreen(isLoggedIn, phone);
    } catch (e) {
      print("Error in splash screen: $e");

      if (mounted) {
        _navigateToLogin();
      }
    }
  }

  void _navigateToNextScreen(bool isLoggedIn, String? phone) {
    if (!mounted) return;

    AuthProviderForDriver authProvider =
    Provider.of<AuthProviderForDriver>(context, listen: false);

    if (phone != null && phone.isNotEmpty && isLoggedIn) {
      // Navigate to home screen
      authProvider.userAuthorizedForDriver(phone, 'DRIVER', context);
    } else {
      // Navigate to login screen
      _navigateToLogin();
    }
  }

  void _navigateToLogin() {
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => const LoginScreenForDriver(
            addedById: '',
            addedByName: '',
            addedByPhone: '',
          ),
        ),
            (route) => false,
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
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/splash.gif'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}