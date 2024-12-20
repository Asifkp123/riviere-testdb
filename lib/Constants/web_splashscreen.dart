import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/web_loginscreen.dart';

import '../Modules/Sales Executive/loginScreen.dart';
import '../constants/my_functions.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // late SharedPreferences prefs;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    localDB().then((_) {
      Timer(const Duration(seconds: 5), () async {
        localDB();
        // // var user = prefs.getString("Phone_Number");
        // // AdminProvider adProvider=Provider.of<AdminProvider>(context, listen: false);
        // LoginProvider loginProvider=Provider.of<LoginProvider>(context, listen: false);
        // print(user);
        // print("iusheiduw");
        // if(user==null){
        //   callNextReplacement(const WebLoginscreen(), context);
        // }else{
        //   loginProvider.adminAuthorized(user, context);
        // }

      });
    });
  }
  Future<void> localDB() async {
    // prefs = await SharedPreferences.getInstance();
  }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Center(
        child: Image.asset("assets/images/imagesplash.png",scale: 5,),
      ),
    );
  }
}
