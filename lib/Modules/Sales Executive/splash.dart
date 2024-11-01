import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

import 'loginScreen.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {

    var height=MediaQuery.of(context).size.height;
    var width= MediaQuery.of(context).size.width;

    return AnimatedSplashScreen(
      duration: 3000,
             splash:"assets/riviere.png",
      nextScreen: const LoginScreen(),
      splashTransition: SplashTransition.fadeTransition,
     // pageTransitionType: PageTransitionType.scale,
        backgroundColor:whiteFFFF,


    );
  }
}
