
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/loginScreen/loginScreenForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';

import 'package:shared_preferences/shared_preferences.dart';

class SplashScreenForStoreOperator extends StatefulWidget {
  @override
  _SplashScreenForStoreOperatorState createState() =>
      _SplashScreenForStoreOperatorState();
}

class _SplashScreenForStoreOperatorState extends State {
  late SharedPreferences prefs;

  Future<void> localDB() async {
    prefs = await SharedPreferences.getInstance();
    prefs.clear();
    print("jnfefnuuwefhuefhu");
  }

  @override
  void initState() {
    super.initState();
    localDB();
    checkLoginState();
  }

  Future<void> checkLoginState() async {

    AuthProviderForStoreOperator authProviderForStoreOperator =
        Provider.of(context, listen: false);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    authProviderForStoreOperator.fixedOtpChecking();
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    String? operatorPhone = prefs.getString('operatorPhoneNumber');
    String? operatorId = prefs.getString('operatorId');
    String? operatorName = prefs.getString('operatorName');

    if (isLoggedIn &&
        operatorPhone != null &&
        operatorName != null &&
        operatorId != null) {
      print("wniudwidnuiwiunu ");
      // Navigate to the home screen
      authProviderForStoreOperator.userAuthorizedForStoreOperator(
          operatorPhone, context);
    } else {
print("smfimmiemiueni ");
      // Navigate to the login screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreenForStoreOperator(
            addedById: '',
            addedByName: '',
            addedByPhone: '',
          ),
        ),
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
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
        ));
  }
}



// class SplashScreenForStoreOperator extends StatefulWidget {
//   @override
//   _SplashScreenForStoreOperatorState createState() => _SplashScreenForStoreOperatorState();
// }
//
// class _SplashScreenForStoreOperatorState extends State<SplashScreenForStoreOperator> {
//   SharedPreferences? prefs;
//   Timer? _splashTimer;
//
//   @override
//   void initState() {
//     super.initState();
//     _startSplashTimer();
//     _preloadSharedPreferences();
//   }
//
//   void _startSplashTimer() {
//     _splashTimer = Timer(Duration(seconds: 5), () {
//       _handleNavigation();
//     });
//   }
//
//   Future<void> _preloadSharedPreferences() async {
//     try {
//       prefs = await SharedPreferences.getInstance();
//     } catch (e) {
//       print('Error loading SharedPreferences: $e');
//     }
//   }
//
//   Future<void> _handleNavigation() async {
//     try {
//       if (prefs == null) {
//         prefs = await SharedPreferences.getInstance();
//       }
//
//       await _checkLoginStateAndNavigate();
//     } catch (e) {
//       print('Error in navigation: $e');
//       _navigateToLogin();
//     }
//   }
//
//   Future<void> _checkLoginStateAndNavigate() async {
//     try {
//       AuthProviderForStoreOperator authProviderForStoreOperator =
//       Provider.of(context, listen: false);
//       bool isLoggedIn = prefs!.getBool('isLoggedIn') ?? false;
//       String? operatorPhone = prefs!.getString('operatorPhoneNumber');
//       String? operatorId = prefs!.getString('operatorId');
//       String? operatorName = prefs!.getString('operatorName');
//       String? operatorRegionId = prefs!.getString('operatorRegionId');
//       String? operatorStoreId = prefs!.getString('operatorStoreId');
//       String? operatorStoreName = prefs!.getString('operatorStoreName');
//
//       if (isLoggedIn &&
//           operatorPhone != null &&
//           operatorName != null &&
//           operatorId != null) {
//
//         print("User is logged in - Direct navigation to home");
//
//         _navigateToHomeDirectly(
//           operatorId: operatorId,
//           operatorName: operatorName,
//           operatorPhone: operatorPhone,
//           operatorRegionId: operatorRegionId ?? '',
//         );
//
//         _performBackgroundOperations(authProviderForStoreOperator, operatorPhone);
//
//       } else {
//         print("User not logged in - Going to login screen");
//         _navigateToLogin();
//       }
//     } catch (e) {
//       print('Error checking login state: $e');
//       _navigateToLogin();
//     }
//   }
//
//   void _navigateToHomeDirectly({
//     required String operatorId,
//     required String operatorName,
//     required String operatorPhone,
//     required String operatorRegionId,
//   }) {
//     if (mounted) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => NavBar_storeOparator(
//             addedById: operatorId,
//             addedByName: operatorName,
//             addedByPhone: operatorPhone,
//             regionId: operatorRegionId,
//           ),
//         ),
//       );
//     }
//   }
//
//   void _performBackgroundOperations(AuthProviderForStoreOperator authProvider, String operatorPhone) {
//     print("_performBackgroundOperations called with phone: $operatorPhone");
//
//     final safeContext = Navigator.of(context).overlay!.context;
//
//     Future.delayed(Duration(milliseconds: 500), () async {
//       try {
//         print("Starting background data refresh...");
//         authProvider.fixedOtpChecking();
//         await authProvider.refreshUserDataInBackground(operatorPhone, safeContext);
//         print("Background operations completed successfully");
//       } catch (e) {
//         print('Background operations failed: $e');
//       }
//     });
//   }
//
//
//
//   void _navigateToLogin() {
//     if (mounted) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => LoginScreenForStoreOperator(
//             addedById: '',
//             addedByName: '',
//             addedByPhone: '',
//           ),
//         ),
//       );
//     }
//   }
//
//   @override
//   void dispose() {
//     _splashTimer?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage('assets/splash.gif'),
//             fit: BoxFit.cover,
//           ),
//         ),
//       ),
//     );
//   }
// }
