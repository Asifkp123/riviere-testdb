// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/LoginScreen/loginScreenForStoreManager.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
// import 'package:riviere/Modules/store%20manager%20(Web)/views/homeScreen/home_screen.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../Controllers/StoreManagerNotificationController.dart';

// class SplashScreenForStoreManager extends StatefulWidget {
//   const SplashScreenForStoreManager({super.key});

//   @override
//   State<SplashScreenForStoreManager> createState() =>
//       _SplashScreenForStoreManagerState();
// }

// class _SplashScreenForStoreManagerState
//     extends State<SplashScreenForStoreManager> {
//   SharedPreferences? prefs;
//   StoreManagerWebProvider? _storeManagerProvider;
//   StoreManagerNotificationProvider? _notificationProvider;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _initializeApp();
//     });
//   }

//   Future<void> _initializeApp() async {
//     try {
//       final localPrefs = await SharedPreferences.getInstance();
//       final savedPhone = localPrefs.getString('staffPhoneNumber');
//       final savedRegionId = localPrefs.getString('staffRegionId');

//       if (savedPhone == null || savedRegionId == null) {
//         _navigateToLogin();
//         return;
//       }

//       // _storeManagerProvider =
//       //     Provider.of<StoreManagerWebProvider>(context, listen: false);
//       // _notificationProvider =
//       //     Provider.of<StoreManagerNotificationProvider>(context, listen: false);

//       // 1. WAIT for the data to actually load from Firebase/Local
//       // We use await here to ensure the Provider is populated
//       // await _prefetchData();

//       final routeIdList = localPrefs.getStringList('staffRouteId');
//       final routeId =
//           (routeIdList?.isNotEmpty ?? false) ? routeIdList!.first : null;

//       // 2. Now that data is ready, a tiny delay for branding
//       await Future.delayed(const Duration(milliseconds: 500));

//       if (mounted) {
//         _navigateToHome(savedRegionId, routeId);
//       }
//     } catch (e) {
//       print("Init error: $e");
//       _navigateToLogin();
//     }
//   }

//   // Future<void> _prefetchData() async {
//   //   try {
//   //     await Future.wait([
//   //       _notificationProvider?.fetchLowStockProducts() ?? Future.value(),
//   //       if (_storeManagerProvider?.currentStaffDetails == null)
// _storeManagerProvider?.loadSavedStaffDetails() ?? Future.value(),
//   //     ]);
//   //   } catch (e) {
//   //     print('Prefetching error: $e');
//   //   }
//   // }

//   Future<void> _navigateToHome(String regionId, String? routeId) async {
//     if (!mounted) return;

//     pushAndRemoveUntil(
//       HomeScreenForStoreManagerWeb(
//         regionId: regionId,
//         routeId: routeId,
//       ),
//       context,
//     );
//   }

//   void _navigateToLogin() {
//     if (!mounted) return;

//     pushAndRemoveUntil(const LoginScreenForStoreManager(), context);
//   }

//   @override
//   void dispose() {
//     _storeManagerProvider = null;
//     _notificationProvider = null;
//     prefs = null;

//     super.dispose();
//   }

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
import 'package:riviere/Services/firestore_logger.dart';

class SplashScreenForStoreManager extends StatefulWidget {
  const SplashScreenForStoreManager({super.key});
  @override
  State<SplashScreenForStoreManager> createState() =>
      _SplashScreenForStoreManagerState();
}

class _SplashScreenForStoreManagerState
    extends State<SplashScreenForStoreManager> {
  SharedPreferences? prefs;
  StoreManagerWebProvider? _storeManagerProvider;
  StoreManagerNotificationProvider? _notificationProvider;

  @override
  void initState() {
    super.initState();
    FirestoreLogger.I.setLocalContext(
      moduleName: 'StoreManagerWeb',
      screenName: 'Store Manager Splash Screen',
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _storeManagerProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);
      _initializeApp();
    });
  }

  Future<void> _initializeApp() async {
    try {

      final localPrefs = await SharedPreferences.getInstance();

      final savedPhone = localPrefs.getString('staffPhoneNumber');
      final savedRegionId = localPrefs.getString('staffRegionId');

      if (savedPhone == null || savedRegionId == null) {

        _navigateToLogin();
        return;
      }

      final routeIdList = localPrefs.getStringList('staffRouteId');
      final routeId =
          (routeIdList?.isNotEmpty ?? false) ? routeIdList!.first : null;

      // Load staff details to restore staffId and other cached data

      try {
        _storeManagerProvider?.resetStaffState();
        await _storeManagerProvider?.loadSavedStaffDetails();

      } catch (e) {

        // Continue anyway — some features may still work
      }

      await Future.delayed(const Duration(milliseconds: 500));

      if (mounted) {
        FirestoreLogger.I.setGlobalContext(
          userId: localPrefs.getString('userId') ?? savedPhone,
          userName: localPrefs.getString('staffName'),
          userRole: 'Store Manager',
          jobRole: localPrefs.getString('job_role') ?? 'Store Manager',
          region: localPrefs.getString('staffRegion'),
          deviceInfo: 'Web Browser',
        );

        _navigateToHome(savedRegionId, routeId);
      } else {

      }
    } catch (e) {
      _navigateToLogin();
    }
  }

  Future<void> _navigateToHome(String regionId, String? routeId) async {

    if (!mounted) {

      return;
    }

    pushAndRemoveUntil(
      HomeScreenForStoreManagerWeb(
        regionId: regionId,
        routeId: routeId,
      ),
      context,
    );
  }

  void _navigateToLogin() {
    if (!mounted) {
      return;
    }
    pushAndRemoveUntil(const LoginScreenForStoreManager(), context);

  }

  @override
  void dispose() {
    _storeManagerProvider = null;
    _notificationProvider = null;
    prefs = null;
    super.dispose();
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
