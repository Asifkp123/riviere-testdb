// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/LoginScreen/loginScreenForStoreManager.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart'; // Import your store manager controller
// import 'package:riviere/Modules/store%20manager%20(Web)/views/homeScreen/home_screen.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class SplashScreenForStoreManager extends StatefulWidget {
//   const SplashScreenForStoreManager({super.key});
//
//   @override
//   State<SplashScreenForStoreManager> createState() =>
//       _SplashScreenForStoreManagerState();
// }
//
// class _SplashScreenForStoreManagerState
//     extends State<SplashScreenForStoreManager> {
//   late SharedPreferences prefs;
//
//
//   @override
//   void initState() {
//     super.initState();
//     _checkLoginStatus();
//   }
//
//   Future<void> _checkLoginStatus() async {
//     // Delay for splash screen display
//     await Future.delayed(Duration(seconds: 2));
//
//     // Get shared preferences
//     prefs = await SharedPreferences.getInstance();
//
//     // Check if user is logged in by looking for saved phone number
//     String? savedPhone = prefs.getString('staffPhoneNumber');
//     String? savedRegionId = prefs.getString('staffRegionId');
//     String? routeId = prefs.getString('staffRouteId');
//
//
//     if (savedPhone != null &&
//         savedPhone.isNotEmpty &&
//         savedRegionId != null &&
//         savedRegionId.isNotEmpty) {
//       // User is logged in, load their data
//       final storeManagerProvider =
//           Provider.of<StoreManagerWebProvider>(context, listen: false);
//       await storeManagerProvider.loadSavedStaffDetails();
//
//
//       // Navigate to home screen
//       pushAndRemoveUntil(HomeScreenForStoreManagerWeb(regionId: savedRegionId,routeId: routeId,), context);
//     } else {
//       // User is not logged in, navigate to login screen
//       pushAndRemoveUntil(LoginScreenForStoreManager(), context);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       body: Center(
//         child: Image.asset(
//           "assets/images/imagesplash.png",
//           scale: 5,
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/LoginScreen/loginScreenForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/homeScreen/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Controllers/StoreManagerNotificationController.dart';

class SplashScreenForStoreManager extends StatefulWidget {
  const SplashScreenForStoreManager({super.key});

  @override
  State<SplashScreenForStoreManager> createState() =>
      _SplashScreenForStoreManagerState();
}

class _SplashScreenForStoreManagerState
    extends State<SplashScreenForStoreManager> {
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    try {

      await Future.delayed(Duration(seconds: 2));

      prefs = await SharedPreferences.getInstance();

      String? savedPhone = prefs.getString('staffPhoneNumber');
      String? savedRegionId = prefs.getString('staffRegionId');

      List<String>? routeIdList = prefs.getStringList('staffRouteId');
      String? routeId = routeIdList?.isNotEmpty == true ? routeIdList!.first : null;

      print('Debug Values:');
      print('savedPhone = $savedPhone');
      print('savedRegionId = $savedRegionId');
      print('routeIdList = $routeIdList');
      print('routeId (first from list) = $routeId');

      if (savedPhone != null &&
          savedPhone.isNotEmpty &&
          savedRegionId != null &&
          savedRegionId.isNotEmpty) {

        print('User is logged in, navigating to home screen');

        try {
          final storeManagerProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);
          StoreManagerNotificationProvider storeManagerNotificationProvider =
          Provider.of<StoreManagerNotificationProvider>(context, listen: false);

          storeManagerNotificationProvider.fetchLowStockProducts();
          await storeManagerProvider.loadSavedStaffDetails();

          if (mounted) {
            pushAndRemoveUntil(
                HomeScreenForStoreManagerWeb(
                  regionId: savedRegionId,
                  routeId: routeId,
                ),
                context);
          }
        } catch (providerError) {

          print('Provider error: $providerError');
          if (mounted) {
            pushAndRemoveUntil(
                HomeScreenForStoreManagerWeb(
                  regionId: savedRegionId,
                  routeId: routeId,
                ),
                context);
          }
        }
      } else {
        print('User not logged in, going to login screen');
        if (mounted) {
          pushAndRemoveUntil(LoginScreenForStoreManager(), context);
        }
      }
    } catch (e) {
      print('Error in splash screen: $e');
      if (mounted) {
        pushAndRemoveUntil(LoginScreenForStoreManager(), context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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