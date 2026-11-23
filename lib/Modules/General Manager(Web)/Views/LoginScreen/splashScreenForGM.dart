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


// class SplashScreenForGM extends StatefulWidget {
//   const SplashScreenForGM({super.key});
//
//   @override
//   State<SplashScreenForGM> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreenForGM> {
//   SharedPreferences? prefs;
//   Timer? _timer;
//   AuthProviderForGM? _authProvider;
//
//   @override
//   void initState() {
//     super.initState();
//     _initializeApp();
//   }
//
//   Future<void> _initializeApp() async {
//     try {
//       prefs = await SharedPreferences.getInstance();
//       if (!mounted) return;
//       _authProvider = Provider.of<AuthProviderForGM>(context, listen: false);
//       _startNavigationTimer();
//     } catch (e) {
//       print("Error initializing app: $e");
//       // Handle error appropriately
//     }
//   }
//
//   void _startNavigationTimer() {
//     _timer = Timer(const Duration(seconds: 4), () {
//       if (!mounted) return;
//
//       _authProvider?.fixedOtpChecking();
//
//       final user = prefs?.getString("phoneNumber");
//
//       if (user == null) {
//         _authProvider?.notifyOtpSendValue(false);
//         if (mounted) {
//           callNextReplacement(const LoginScreenForGM(), context);
//         }
//       } else {
//         if (mounted) {
//           _authProvider?.userAuthorizedForGM(user, context);
//         }
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     _timer = null;
//     _authProvider = null;
//     prefs = null;
//
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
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








import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Services/firestore_logger.dart';

class SplashScreenForGM extends StatefulWidget {
  const SplashScreenForGM({super.key});

  @override
  State<SplashScreenForGM> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreenForGM> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAuthAndNavigate();
    });
  }

  Future<void> _checkAuthAndNavigate() async {
    if (!mounted) return;

    FirestoreLogger.I.setLocalContext(
      moduleName: 'GeneralManagerWeb',
      screenName: 'GM Splash Screen',
    );

    final authProvider = Provider.of<AuthProviderForGM>(context, listen: false);
    final prefs = await SharedPreferences.getInstance();

    authProvider.fixedOtpChecking();

     final phoneNumber = prefs.getString("phoneNumber");

    if (phoneNumber != null) {
      FirestoreLogger.I.setGlobalContext(
        userId: phoneNumber,
        userRole: 'General Manager',
      );
    }

    if (phoneNumber == null) {
      authProvider.notifyOtpSendValue(false);
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreenForGM()),
        );
      }
    } else {
      if (mounted) {
        await authProvider.userAuthorizedForGM(phoneNumber, context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/imagesplash.png",
              scale: 5,
            ),
            const SizedBox(height: 20),
            // const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
