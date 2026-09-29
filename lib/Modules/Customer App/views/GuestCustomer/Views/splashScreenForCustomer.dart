import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/SalesManager/views/loginScreen/loginScreenForSalesManager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Constants/my_functions.dart';
import '../../Login Screen/addLocationScreen.dart';
import '../../Login Screen/registrationScreen.dart';
import '../../LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:riviere/Services/firestore_logger.dart';



class SplashScreenForCustomerApp extends StatefulWidget {
  const SplashScreenForCustomerApp({super.key});

  @override
  _SplashScreenForCustomerAppState createState() =>
      _SplashScreenForCustomerAppState();
}

class _SplashScreenForCustomerAppState extends State<SplashScreenForCustomerApp> {
  late SharedPreferences prefs;
  Timer? _splashTimer;

  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
  }

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await localDB();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'CustomerApp',
      screenName: 'Customer App Splash Screen',
    );
    final loginPro = Provider.of<LoginProvider>(context, listen: false);
    final custPro  = Provider.of<CustomerProvider>(context, listen: false);
    await loginPro.getAppVersion();
    loginPro.fixedOtpChecking();
    loginPro.lockApp();
    // Pre-fetch all products and coupons for cart price resolution
    custPro.fetchAllProductsAndCoupons();
    _splashTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      var customerId = prefs.getString("customerId");
      var customerPhone = prefs.getString("whatsAppNumber");
      custPro.getAllRegions();
      loginPro.fetchDeliveryDays();

      if (customerId == null || customerId.isEmpty) {
        callNextReplacement(Addlocationscreen(), context);
      } else {
        FirestoreLogger.I.setGlobalContext(
          userId: customerId,
          userName: prefs.getString('customerName'),
          userRole: 'Customer',
          route: prefs.getString('routeNo'),
          region: prefs.getString('region'),
          deviceInfo: 'Mobile',
        );
        loginPro.userAuthorized(customerPhone, context, savedCustomerId: customerId);
      }
    });
  }

  @override


  void dispose() {
    _splashTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/CustomerApp/customerAppSplashScreen.gif'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}


// class _SplashScreenForCustomerAppState extends State<SplashScreenForCustomerApp> {
//   late SharedPreferences prefs;
//   Future<void> localDB() async {
//     prefs = await SharedPreferences.getInstance();
//     // prefs.clear();
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     localDB();
//     LoginProvider loginPro=Provider.of<LoginProvider>(context,listen: false);
//     CustomerProvider custPro =Provider.of<CustomerProvider>(context,listen: false);
//     loginPro.lockApp();
//     loginPro.getAppVersion();
//     loginPro.fixedOtpChecking();
//     Timer(const Duration(seconds: 3), () {
//       var customerId = prefs.getString("customerId");
//       var customerPhone = prefs.getString("customerPhone");
//       custPro.getAllRegions();
//       if (customerId == null) {
//         prefs.setString('region', "Al Barsha");
//         callNextReplacement(Addlocationscreen(), context);
//         // callNextReplacement(RegistrationscreenForCA(), context);
//       }else{
//         loginPro.userAuthorized(customerPhone, context);
//       }
//     }
//       // }
//
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         backgroundColor: Colors.white, // Background color
//         body: Container(
//           width: double.infinity,
//           height: double.infinity,
//           decoration: const BoxDecoration(
//               image: DecorationImage(
//                   image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
//         ));
//   }
// }
