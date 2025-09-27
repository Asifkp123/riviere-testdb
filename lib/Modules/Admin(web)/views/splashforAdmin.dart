import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/LoginScreen/loginScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/myColors.dart';
import '../controllers/authProvider.dart';

class SplashScreenForAdmin extends StatefulWidget {
  const SplashScreenForAdmin({super.key});

  @override
  State<SplashScreenForAdmin> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreenForAdmin> {
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    // localDB();
    Timer(const Duration(seconds: 4), () {
      AuthProviderForAdmin authProviderForAdmin = Provider.of<AuthProviderForAdmin>(context, listen: false);
      // authProviderForAdmin.fixedOtpChecking();
      print("here");
      ///asif commented
      // var user = prefs.getString("PHONE_NUMBER");
      var user = "9946063002";

      ///asif commented

      if (user == null) {
        ///asif commented

        // authProviderForAdmin.notifyOtpSendValue(false);
        ///asif commented

        authProviderForAdmin.userAuthorizedForAdmin(user, context);
        ///asif commented

        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(builder: (context) =>  LoginScreenAdmin()),
        // );
        ///asif commented

      } else {
        authProviderForAdmin.userAuthorizedForAdmin(user, context);
      }
    });
  }

  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Center(
        child: Image.asset("assets/images/imagesplash.png", scale: 5),
      ),
    );
  }
}