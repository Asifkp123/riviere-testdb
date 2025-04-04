// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:riviere/Modules/Store%20Operator/views/loginScreen/loginScreenForStoreOperator.dart';
//
// class SplashScreenForStoreOperator extends StatefulWidget {
//   final String addedById;
//   final String addedByName;
//   final String addedByPhone;
//
//   // Add a constructor to initialize the fields
//   SplashScreenForStoreOperator({
//     required this.addedById,
//     required this.addedByName,
//     required this.addedByPhone,
//   });
//
//   @override
//   _SplashScreenForStoreOperatorState createState() =>
//       _SplashScreenForStoreOperatorState();
// }
// class _SplashScreenForStoreOperatorState
//     extends State<SplashScreenForStoreOperator> {
//   @override
//   void initState() {
//     super.initState();
//
//     // 🔹 Delay for 3 seconds then navigate
//     Timer(Duration(milliseconds: 5000), () {
//       // User? user = FirebaseAuth.instance.currentUser;
//
//       // if (user != null) {
//       //   // 🔹 If user is logged in, go to Home Screen
//       //   Navigator.pushReplacement(
//       //     context,
//       //     MaterialPageRoute(builder: (context) => BottomNavigation()),
//       //   );
//       // } else {
//       //   // 🔹 If user is not logged in, go to Login Screen
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => LoginScreenForStoreOperator(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,)),
//       );
//     }
//         // }
//
//         );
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
import 'package:riviere/Modules/Store%20Operator/views/loginScreen/loginScreenForStoreOperator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../navBar_StoreOperator/navBar_storeOperator.dart';

class SplashScreenForStoreOperator extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;

  SplashScreenForStoreOperator({
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  });

  @override
  _SplashScreenForStoreOperatorState createState() =>
      _SplashScreenForStoreOperatorState();
}

class _SplashScreenForStoreOperatorState
    extends State<SplashScreenForStoreOperator> {

  @override
  void initState() {
    super.initState();

    Timer(Duration(milliseconds: 5000), () {
      checkLoginStatus();
    });
  }

  void checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    String? savedUserId = prefs.getString('userId');
    String? savedUserName = prefs.getString('userName');
    String? savedUserPhone = prefs.getString('userPhone');

    if (isLoggedIn && savedUserId != null && savedUserName != null && savedUserPhone != null) {


      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => NavBar_storeOparator(
            addedById: savedUserId,
            addedByName: savedUserName,
            addedByPhone: savedUserPhone,
          ),
        ),
      );
    }

    else {


      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreenForStoreOperator(
            addedById: widget.addedById,
            addedByName: widget.addedByName,
            addedByPhone: widget.addedByPhone,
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