import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/loginScreen_CustomerCare.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../Modules/Customer Care (Web)/Controllers/authProviderForCustomerCare.dart';
import '../Modules/Customer Care (Web)/Controllers/home_screen_provider.dart';
import '../Modules/Customer Care (Web)/views/HomeScreen_CustomerCare.dart';
import '../Modules/Customer Care (Web)/views/PendingTasksForCustomerCare/pendingTasksHomeFor_CustomerCare.dart';
import 'package:riviere/Services/firestore_logger.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override 
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late SharedPreferences prefs;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    localDB();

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
      AuthProviderForCustomerCare log =
          Provider.of<AuthProviderForCustomerCare>(context, listen: false);
      HomeScreenProviderForCC pro =
          Provider.of<HomeScreenProviderForCC>(context, listen: false);
      CustomerCareWebMainProvider custWebPro =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);

      Future.delayed(const Duration(seconds: 2), () async {
        var userName = prefs.getString("user_name");
        var password = prefs.getString("password");
        var designation = prefs.getString("Designation");
        
        var userIdVal = prefs.getString('adminDocId') ?? userName ?? 'Unknown';
        var userNameVal = prefs.getString('adminName') ?? userName;
        var userRoleVal = designation ?? 'Admin';
        var deviceInfoVal = 'Web Browser';

        print("===== FirestoreLogger setGlobalContext =====");
        print("userId: $userIdVal");
        print("userName: $userNameVal");
        print("userRole: $userRoleVal");
        print("deviceInfo: $deviceInfoVal");
        print("============================================");

        FirestoreLogger.I.setGlobalContext(
          userId: userIdVal,
          userName: userNameVal,
          userRole: userRoleVal,
          deviceInfo: deviceInfoVal,
        );

        log.isPasswordVisible = false;
        print("$designation asdasdasdasdadsasd");
        if (userName != null && password != null) {
          String result =
              await log.customerCareAuthorization(userName, password);
          pro.fetchProfileDetails();
          if (result == "Login Success") {
            if (designation == "Customer Care") {
              pushAndRemoveUntil(HomeScreen_CustomerCare(), context);
              // custWebPro.fetchStaffForSections(); // Optimized: Removed bulk 1,695 reads on startup. Staff is fetched on-demand by route/section.
              log.usernameController.clear();
              log.passwordController.clear();
            }
          } else {
            pushAndRemoveUntil(const LoginScreen_CustomerCare(), context);
          }
        } else {
          pushAndRemoveUntil(const LoginScreen_CustomerCare(), context);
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
          ? const Center(
              child:
                  CircularProgressIndicator()) // Show loading until initialized
          : isWebView
              ? Center(
                  child: Image.asset(
                    "assets/images/imagesplash.png",
                    scale: 5,
                  ),
                )
              : const Center(
                  child: Text(
                    "CustomerCare is only available on desktop web browsers. Please access it from a desktop web browser.",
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
