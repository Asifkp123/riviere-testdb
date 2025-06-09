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
    localDB();
    Timer(const Duration(seconds: 4), () {
      AuthProviderForAdmin authProviderForAdmin = Provider.of<AuthProviderForAdmin>(context, listen: false);
      authProviderForAdmin.fixedOtpChecking();
      // var user = prefs.getString("phoneNumber");
      var user = prefs.getString("mobileNumber");
      if (user == null) {
        authProviderForAdmin.notifyOtpSendValue(false);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) =>  LoginScreenAdmin()),
        );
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