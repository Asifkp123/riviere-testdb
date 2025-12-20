import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../Cashier(Web)/Controllers/authProviderForCashier.dart';
import '../../../Cashier(Web)/Views/LoginScreen/loginScreenForCashier.dart';
import '../../Controllers/authProviderForGM.dart';
import 'loginScreenForGM.dart';


class SplashScreenForGM extends StatefulWidget {
  const SplashScreenForGM({super.key});

  @override
  State<SplashScreenForGM> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreenForGM> {
  late SharedPreferences prefs;


  @override
  void initState() {
    localDB();
    // TODO: implement initState
    super.initState();

    Timer(const Duration(seconds: 4), ()  {
      AuthProviderForGM authProForCashier=Provider.of<AuthProviderForGM>(context,listen: false);
      authProForCashier.fixedOtpChecking();
      var user = prefs.getString("phoneNumber");
      if (user == null) {
        authProForCashier.notifyOtpSendValue(false);
        callNextReplacement(const LoginScreenForGM(), context);
      }else{
        authProForCashier.userAuthorizedForGM(user, context);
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
        child: Image.asset("assets/images/imagesplash.png",scale: 5,),
      ),
    );
  }
}