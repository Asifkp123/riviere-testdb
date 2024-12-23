import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/loginScreen.dart';

class SplashScreenForApp extends StatefulWidget {
  const SplashScreenForApp({super.key});

  @override
  State<SplashScreenForApp> createState() => SplashScreenForAppState();
}

class SplashScreenForAppState extends State<SplashScreenForApp> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return AnimatedSplashScreen(
      duration: 3000,
      splash: "assets/riviere.png",
      nextScreen: LoginScreenForApp(),
      splashTransition: SplashTransition.fadeTransition,
      // pageTransitionType: PageTransitionType.scale,
      backgroundColor: whiteFFFF,
    );
  }
}
