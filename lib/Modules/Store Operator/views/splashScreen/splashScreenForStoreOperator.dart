// // import 'dart:async';
// // import 'package:flutter/material.dart';
// // import 'package:riviere/Modules/Store%20Operator/views/loginScreen/loginScreenForStoreOperator.dart';
// //
// // class SplashScreenForStoreOperator extends StatefulWidget {
// //   final String addedById;
// //   final String addedByName;
// //   final String addedByPhone;
// //
// //   // Add a constructor to initialize the fields
// //   SplashScreenForStoreOperator({
// //     required this.addedById,
// //     required this.addedByName,
// //     required this.addedByPhone,
// //   });
// //
// //   @override
// //   _SplashScreenForStoreOperatorState createState() =>
// //       _SplashScreenForStoreOperatorState();
// // }
// // class _SplashScreenForStoreOperatorState
// //     extends State<SplashScreenForStoreOperator> {
// //   @override
// //   void initState() {
// //     super.initState();
// //
// //     // 🔹 Delay for 3 seconds then navigate
// //     Timer(Duration(milliseconds: 5000), () {
// //       // User? user = FirebaseAuth.instance.currentUser;
// //
// //       // if (user != null) {
// //       //   // 🔹 If user is logged in, go to Home Screen
// //       //   Navigator.pushReplacement(
// //       //     context,
// //       //     MaterialPageRoute(builder: (context) => BottomNavigation()),
// //       //   );
// //       // } else {
// //       //   // 🔹 If user is not logged in, go to Login Screen
// //       Navigator.pushReplacement(
// //         context,
// //         MaterialPageRoute(builder: (context) => LoginScreenForStoreOperator(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,)),
// //       );
// //     }
// //         // }
// //
// //         );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //         backgroundColor: Colors.white, // Background color
// //         body: Container(
// //           width: double.infinity,
// //           height: double.infinity,
// //           decoration: BoxDecoration(
// //               image: DecorationImage(
// //                   image: AssetImage('assets/splash.gif'), fit: BoxFit.cover)),
// //         ));
// //   }
// // }

// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
// import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
// import 'package:riviere/Modules/Store%20Operator/views/loginScreen/loginScreenForStoreOperator.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../navBar_StoreOperator/navBar_storeOperator.dart';

// class SplashScreenForStoreOperator extends StatefulWidget {
//   final String addedById;
//   final String addedByName;
//   final String addedByPhone;

//   SplashScreenForStoreOperator({
//     required this.addedById,
//     required this.addedByName,
//     required this.addedByPhone,
//   });

//   @override
//   _SplashScreenForStoreOperatorState createState() =>
//       _SplashScreenForStoreOperatorState();
// }

// class _SplashScreenForStoreOperatorState
//     extends State<SplashScreenForStoreOperator> {
//   @override
//   void initState() {
//     super.initState();

//     Timer(Duration(milliseconds: 5000), () {
//       checkLoginStatus();
//     });
//   }

//   Future<void> checkLoginStatus() async {
//     // Delay already handled by Timer in initState

//     // Get shared preferences
//     SharedPreferences prefs = await SharedPreferences.getInstance();

//     // Check if user is logged in by looking for saved data
//     String? savedPhone = prefs.getString('staffPhoneNumber');
//     String? savedRegionId = prefs.getString('staffRegionId');
//     print(savedRegionId);
//     if (savedPhone != null &&
//         savedPhone.isNotEmpty &&
//         savedRegionId != null &&
//         savedRegionId.isNotEmpty) {
//       // User is logged in, load their data
//       final storeOperatorProvider =
//           Provider.of<DbProviderForStoreOperator>(context, listen: false);
//       // await storeOperatorProvider.loadSavedStaffDetails();

//       // Navigate using post frame callback to ensure context is safe
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (context) => NavBar_storeOparator(
//               addedById: widget.addedById,
//               addedByName: widget.addedByName,
//               addedByPhone: savedPhone,
//             ),
//           ),
//         );
//       });
//     } else {
//       // User not logged in, go to login screen
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => LoginScreenForStoreOperator(
//             addedById: widget.addedById,
//             addedByName: widget.addedByName,
//             addedByPhone: widget.addedByPhone,
//           ),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage('assets/splash.gif'),
//             fit: BoxFit.cover,
//           ),
//         ),
//       ),
//     );
//   }
// }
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
    print('isLoggedIn: $isLoggedIn');
    print('operatorPhone: $operatorPhone');
    print('operatorId: $operatorId');
    print('operatorName: $operatorName');
    if (isLoggedIn &&
        operatorPhone != null &&
        operatorName != null &&
        operatorId != null) {
      print('Go to homeScree');
      // Navigate to the home screen
      authProviderForStoreOperator.userAuthorizedForStoreOperator(
          operatorPhone, context);
      
    } else {
      print('Go to LoginScree');
      // Navigate to the login screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreenForStoreOperator(
            addedById: operatorId ?? '',
            addedByName: operatorName ?? '',
            addedByPhone: operatorPhone ?? '',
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
