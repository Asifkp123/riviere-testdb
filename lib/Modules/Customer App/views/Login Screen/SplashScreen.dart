import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/controller/authProviderForSE.dart';
import 'addLocationScreen.dart';
import 'getOtpScreen.dart';
import 'otpScreen.dart';

// class SplashscreenCustomerApp extends StatefulWidget {
//   const SplashscreenCustomerApp({super.key});
//
//   @override
//   State<SplashscreenCustomerApp> createState() => _SplashscreenCustomerAppState();
// }
//
// class _SplashscreenCustomerAppState extends State<SplashscreenCustomerApp> {
//
//   late SharedPreferences prefs;
//
//   Future<void> localDB() async {
//     print("Starting localDB");
//     prefs = await SharedPreferences.getInstance();
//     var user = prefs.getString("PHONE");
//     print("Found user in prefs: $user");
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     initializeApp();
//   }
//
//   Future<void> initializeApp() async {
//     await localDB();
//
//     AuthProviderForSE authProviderForSE = Provider.of<AuthProviderForSE>(
//         context, listen: false);
//     LoginProvider loginCustomer = Provider.of<LoginProvider>(
//         context, listen: false);
//
//     authProviderForSE.lockApp();
//     authProviderForSE.getAppVersion();
//
//
//     var user = prefs.getString("PHONE");
//     if (user == null) {
//       print("User not found, navigating to OTP screen.");
//       if (mounted) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => Getotpscreen()),
//         );
//       }
//     } else {
//       loginCustomer.userAuthorized(user, context);
//       print("User found: $user");
//       // Navigator.pushReplacement(
//       //   context,
//       //   MaterialPageRoute(builder: (context) => Addlocationscreen()),
//       // );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           color: Colors.white,
//         ),
//         child: Center(
//           child: Image.asset(
//             'assets/gif/splashForCustomerApp.gif',
//             fit: BoxFit.cover,
//           ),
//         ),
//       ),
//     );
//   }
// }

