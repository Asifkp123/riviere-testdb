

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Modules/Driver/Provider/authProviderForDriver.dart';
import 'package:riviere/Modules/Salesman/controllers/authProviderForSalesMan.dart';
import '../../../Sales Executive/controller/authProviderForSE.dart';
import '../loginScreen/loginScreenForDriver.dart';
import '../navBarScreen_Driver/navBarScreen_Driver.dart'; // Import NavBarScreen

class SplashScreenForDriver extends StatefulWidget {
  const SplashScreenForDriver({super.key});

  @override
  _SplashScreenForDriverState createState() => _SplashScreenForDriverState();
}

class _SplashScreenForDriverState extends State<SplashScreenForDriver> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final futures = await Future.wait([
        Future.value(prefs.getBool('splashShown') ?? false),
        Future.value(prefs.getBool('isLoggedIn') ?? false),
        Future.value(prefs.getString('staffPhoneNumber')),
      ]);

      bool splashShown = futures[0] as bool;
      bool isLoggedIn = futures[1] as bool;
      String? phone = futures[2] as String?;

      // Get providers
      AuthProviderForDriver authProvider =
      Provider.of<AuthProviderForDriver>(context, listen: false);
      AuthProviderForSalesMan authProviderForSalesMan =
      Provider.of<AuthProviderForSalesMan>(context, listen: false);

      AuthProviderForSE authProviderForSE=Provider.of<AuthProviderForSE>(context,listen: false);
      authProviderForSE.lockAppDriver();
      authProviderForSE.getAppVersion();
      authProviderForSalesMan.fixedOtpChecking();
      authProvider.fixedOtpChecking();

      if (splashShown) {
        _navigateToNextScreen(isLoggedIn, phone);
        return;
      }

      await Future.wait([
        Future.delayed(Duration(milliseconds: 500)),
        prefs.setBool('splashShown', true),
      ]);

      if (!mounted) return;

      _navigateToNextScreen(isLoggedIn, phone);
    } catch (e) {
      print("Error in splash screen: $e");

      if (mounted) {
        _navigateToLogin();
      }
    }
  }

  void _navigateToNextScreen(bool isLoggedIn, String? phone) {
    if (!mounted) return;

    AuthProviderForDriver authProvider =
    Provider.of<AuthProviderForDriver>(context, listen: false);

    if (phone != null && phone.isNotEmpty && isLoggedIn) {
      authProvider.userAuthorizedForDriver(phone, 'DRIVER', context);
    } else {
      // Navigate to login screen
      _navigateToLogin();
    }
  }

  void _navigateToLogin() {
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => const LoginScreenForDriver(
            addedById: '',
            addedByName: '',
            addedByPhone: '',
          ),
        ),
            (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/splash.gif'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

