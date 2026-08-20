import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'DashboardScreen/homeScreen.dart';
import 'loginScreen/loginScreenForFM.dart';
import 'package:riviere/Services/firestore_logger.dart';

class SplashScreenForFinanceManager extends StatefulWidget {
  const SplashScreenForFinanceManager({super.key});

  @override
  State<SplashScreenForFinanceManager> createState() => _SplashScreenForFinanceManager();
}

class _SplashScreenForFinanceManager
    extends State<SplashScreenForFinanceManager> {
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'FinanceManagerWeb',
      screenName: 'Finance Manager Splash Screen',
    );
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    prefs = await SharedPreferences.getInstance();
    await Future.delayed(Duration(seconds: 2));
    _checkLoginStatus();
  }


  Future<void> _checkLoginStatus() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'splashCheckLoginStatus_FM',
    );
    try {
      String? savedPhone = prefs.getString('staffPhoneNumber');
      String? staffJobRole = prefs.getString('staffJobRole');

      print("Saved Job Role in Splash Screen FM: $staffJobRole");
      print("Saved Phone in Splash Screen FM: $savedPhone");

      if (savedPhone != null &&
          savedPhone.isNotEmpty &&
          staffJobRole == "Finance Manager") {

        if (!mounted) {
          session.end();
          return;
        }

        final fmProvider = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
        await fmProvider.loadCurrentUserHeadCashierData();
        if (!mounted) {
          session.end();
          return;
        }

        FirestoreLogger.I.setGlobalContext(
          userId: prefs.getString('userId') ?? savedPhone,
          userName: prefs.getString('staffName'),
          userRole: 'Finance Manager',
          jobRole: staffJobRole,
          region: prefs.getString('staffRegion'),
          deviceInfo: 'Web Browser',
        );

        pushAndRemoveUntil(
          DashboardScreenForFinanceManager(
            staffName: prefs.getString('staffName'),
            jobRole: staffJobRole,
            staffId: prefs.getString('staffId'),
          ),
          context,
        );
      } else {
        if (!mounted) {
          session.end();
          return;
        }
        pushAndRemoveUntil(LoginScreenForFM(), context);
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("Error in FM splash screen check: $e");
    } finally {
      session.end();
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