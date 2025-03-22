import 'dart:async';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Operator/views/loginScreen/loginScreenForStoreOperator.dart';

class SplashScreenForStoreOperator extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;

  // Add a constructor to initialize the fields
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

    // 🔹 Delay for 3 seconds then navigate
    Timer(Duration(milliseconds: 5000), () {
      // User? user = FirebaseAuth.instance.currentUser;

      // if (user != null) {
      //   // 🔹 If user is logged in, go to Home Screen
      //   Navigator.pushReplacement(
      //     context,
      //     MaterialPageRoute(builder: (context) => BottomNavigation()),
      //   );
      // } else {
      //   // 🔹 If user is not logged in, go to Login Screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreenForStoreOperator(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,)),
      );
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
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
        ));
  }
}
