// import 'dart:async';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Modules/Admin(web)/views/LoginScreen/loginScreen.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../../../Constants/myColors.dart';
// import '../../Customer App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
// import '../controllers/authProvider.dart';
//
// class SplashScreenForAdmin extends StatefulWidget {
//   const SplashScreenForAdmin({super.key});
//
//   @override
//   State<SplashScreenForAdmin> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreenForAdmin> {
//   late SharedPreferences prefs;
//
//   String? user;
//
//
//   Future<void> localDB() async {
//     prefs = await SharedPreferences.getInstance();
//     user = prefs.getString("ADMIN_PHONE");
//   }
//   @override
//   void initState() {
//     super.initState();
//     localDB();
//     Timer(const Duration(seconds: 4), () {
//       AuthProviderForAdmin authProviderForAdmin = Provider.of<AuthProviderForAdmin>(context, listen: false);
//       // authProviderForAdmin.fixedOtpChecking();
//       print("here");
//       ///asif commented
//       // var user = prefs.getString("PHONE_NUMBER");
//       // var user = "9946063002";
//
//       ///asif commented
//
//       // if (user == null) {
//         ///asif commented
//
//         // authProviderForAdmin.notifyOtpSendValue(false);
//         ///asif commented
//         LoginProvider loginProvider = Provider.of<LoginProvider>(context, listen: false);
//
//         if (kIsWeb&&user!.isNotEmpty ) {
//           // User exists, navigate directly to AdminSidebarScreen
//           loginProvider.adminAuthorized(prefs.getString("ADMIN_PHONE").toString(), context,);
//         }else{
//           callNext(LoginScreenAdmin(), context);
//         }
//         // authProviderForAdmin.userAuthorizedForAdmin(user, context);
//         ///asif commented
//
//         // Navigator.pushReplacement(
//         //   context,
//         //   MaterialPageRoute(builder: (context) =>  LoginScreenAdmin()),
//         // );
//         ///asif commented
//
//       }
//       // else {
//       //   authProviderForAdmin.userAuthorizedForAdmin(user, context);
//       // }
//     });
//   }
//
//   // Future<void> localDB() async {
//   //   prefs = await SharedPreferences.getInstance();
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       body: Center(
//         child: Image.asset("assets/images/imagesplash.png", scale: 5),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/myColors.dart';
import '../../Customer App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import '../controllers/authProvider.dart';
import '../views/LoginScreen/loginScreen.dart';

class SplashScreenForAdmin extends StatefulWidget {
  const SplashScreenForAdmin({super.key});

  @override
  State<SplashScreenForAdmin> createState() => _SplashScreenForAdminState();
}

class _SplashScreenForAdminState extends State<SplashScreenForAdmin> {
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    _initializeSplash();
  }

  /// Handles localDB + delayed navigation safely
  Future<void> _initializeSplash() async {
    prefs = await SharedPreferences.getInstance();
    final user = prefs.getString("ADMIN_PHONE");

    // Add a short delay for splash effect
    await Future.delayed(const Duration(seconds: 3));

    final authProvider = Provider.of<AuthProviderForAdmin>(context, listen: false);
    final loginProvider = Provider.of<LoginProvider>(context, listen: false);

    // Check if user exists
    if (kIsWeb && user != null && user.isNotEmpty) {
      // Auto-login
      loginProvider.adminAuthorized(user, context);
    } else {
      // Go to login screen
      callNext(LoginScreenAdmin(), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Center(
        child: Image.asset("assets/images/imagesplash.png", scale: 5),
      ),
    );
  }
}
