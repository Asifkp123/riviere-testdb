import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'DashboardScreen/homeScreen.dart';
import 'loginScreen/loginScreenForFM.dart';

class SplashScreenForFinanceManager extends StatefulWidget {
  const SplashScreenForFinanceManager({super.key});

  @override
  State<SplashScreenForFinanceManager> createState() =>
      _SplashScreenForFinanceManager();
}

class _SplashScreenForFinanceManager
    extends State<SplashScreenForFinanceManager> {
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    prefs = await SharedPreferences.getInstance();
    await Future.delayed(Duration(seconds: 2));
    _checkLoginStatus();
  }


  Future<void> _checkLoginStatus() async {
    String? savedPhone = prefs.getString('staffPhoneNumber');
    String? staffJobRole = prefs.getString('staffJobRole');

    print("Saved Job Role in Splash Screen FM: $staffJobRole");
    print("Saved Phone in Splash Screen FM: $savedPhone");

    if (savedPhone != null &&
        savedPhone.isNotEmpty &&
        staffJobRole == "Finance Manager") {

      if (!mounted) {
        return;
      }


      final fmProvider = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
      await fmProvider.loadCurrentUserHeadCashierData();
      if (!mounted) {
        return;
      }

      pushAndRemoveUntil(
        DashboardScreenForFinanceManager(
          staffName: prefs.getString('staffName'),
          jobRole: staffJobRole,
          staffId: prefs.getString('staffId'),
        ),
        context,
      );
    } else {
      if (!mounted) return;
      pushAndRemoveUntil(LoginScreenForFM(), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Center(
        child: Image.asset(
          "assets/images/imagesplash.png",
          scale: 5,
        ),
      ),
    );
  }
}