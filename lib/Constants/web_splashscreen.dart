import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/loginScreen_CustomerCare.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Modules/Customer Care (Web)/Controllers/authProviderForCustomerCare.dart';
import '../Modules/Customer Care (Web)/Controllers/home_screen_provider.dart';
import '../Modules/Customer Care (Web)/views/HomeScreen_CustomerCare.dart';
import '../Modules/Customer Care (Web)/views/PendingTasksForCustomerCare/pendingTasksHomeFor_CustomerCare.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late SharedPreferences prefs;

  @override
  void initState() {
    localDB();
    // TODO: implement initState
    super.initState();
    // localDB().then((_) {
    //   Timer(const Duration(seconds: 5), () async {
    //
    //     // // var user = prefs.getString("Phone_Number");
    //     // // AdminProvider adProvider=Provider.of<AdminProvider>(context, listen: false);
    //     // LoginProvider loginProvider=Provider.of<LoginProvider>(context, listen: false);
    //     // print(user);
    //     // print("iusheiduw");
    //     // if(user==null){
    //     //   callNextReplacement(const WebLoginscreen(), context);
    //     // }else{
    //     //   loginProvider.adminAuthorized(user, context);
    //     // }
    //
    //   });
    // });
    AuthProviderForCustomerCare log=Provider.of<AuthProviderForCustomerCare>(context,listen:false);
    HomeScreenProviderForCC pro=Provider.of<HomeScreenProviderForCC>(context,listen:false);

    Future.delayed(Duration(seconds: 2),() async {
      var userName = prefs.getString("user_name");
      var password = prefs.getString("password");
      var designation = prefs.getString("Designation");
      print(designation.toString()+" asdasdasdasdadsasd");
      if(userName!=null&&password!=null){
        String result =await  log.customerCareAuthorization(userName, password);
        pro.fetchProfileDetails();
        if(result=="Login Success"){
          if(designation=="Customer Care"){

            pushAndRemoveUntil(HomeScreen_CustomerCare(), context);
            log.usernameController.clear;
            log.passwordController.clear;
            // pushAndRemoveUntil(PendingTasksHomeForCustomerCare(), context);
          }
        }else{
          pushAndRemoveUntil(LoginScreen_CustomerCare(), context);
        }
      }else{
        pushAndRemoveUntil(LoginScreen_CustomerCare(), context);
      }


    },);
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
