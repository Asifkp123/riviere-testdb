import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/LoginScreen/loginScreenForCustomerCareManager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Controllers/authProviderForCashier.dart';
import '../homePage.dart/home_page_customercare_manager.dart';
import 'package:riviere/Services/firestore_logger.dart';

class SplashScreenForCustomerCareManager extends StatefulWidget {
  const SplashScreenForCustomerCareManager({super.key});

  @override
  State<SplashScreenForCustomerCareManager> createState() => _SplashScreenForCustomerCareManagerState();
}

class _SplashScreenForCustomerCareManagerState extends State<SplashScreenForCustomerCareManager> {
  late SharedPreferences prefs;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'CustomerCareManagerWeb',
      screenName: 'CCM Splash Screen',
    );
    localDB();

    // Use addPostFrameCallback to access MediaQuery after the first frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleSplashLogic();
    });
  }

  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
  }

  void _handleSplashLogic() {
    // Only proceed if screen width is >= 800 (web-like view)
    double screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth >= 800) {
      AuthProviderForCustomerCareManager log = Provider.of<AuthProviderForCustomerCareManager>(context, listen: false);

      Future.delayed(const Duration(seconds: 2), () async {
        var userName = prefs.getString("user_name");
        var password = prefs.getString("password");
        var designation = prefs.getString("Designation");
        log.isPasswordVisible = false;
        print(designation.toString() + " Customer Care Manager Splash");
        if (userName != null && password != null) {
          String result = await log.customerCareManagerAuthorization(userName, password);
          if (result == "Login Success") {

            if (designation == "Customer Care Manager") {
              FirestoreLogger.I.setGlobalContext(
                userId: prefs.getString('userId') ?? userName,
                userName: prefs.getString('staffName') ?? userName,
                userRole: 'Customer Care Manager',
                jobRole: designation,
                region: prefs.getString('staffRegion'),
                deviceInfo: 'Web Browser',
              );
              pushAndRemoveUntil(const HomePageForCustomerCareManager(), context);
              log.usernameController.clear();
              log.passwordController.clear();
            }
          } else {
            pushAndRemoveUntil(const LoginScreenForCustomerCareManager(), context);
          }
        } else {
          pushAndRemoveUntil(const LoginScreenForCustomerCareManager(), context);
        }
      });
    }
    setState(() {
      _isInitialized = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isWebView = screenWidth >= 800;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: !_isInitialized
          ? const Center(child: CircularProgressIndicator()) // Show loading until initialized
          : isWebView
          ? Center(
        child: Image.asset(
          "assets/images/imagesplash.png",
          scale: 5,
        ),
      )
          : const Center(
        child: Text(
          "Customer Care Manager is only available on desktop web browsers. Please access it from a desktop web browser.",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}






