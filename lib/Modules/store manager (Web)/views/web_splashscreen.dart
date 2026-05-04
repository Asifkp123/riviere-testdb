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
    print('🔵 [SPLASH] initState() called | time: ${DateTime.now()}');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('🔵 [SPLASH] addPostFrameCallback fired | time: ${DateTime.now()}');
      _storeManagerProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);
      _initializeApp();
    });
  }

  Future<void> _initializeApp() async {
    print('🔵 [SPLASH] _initializeApp() START | time: ${DateTime.now()}');
    try {
      print(
          '🔵 [SPLASH] Getting SharedPreferences... | time: ${DateTime.now()}');
      final localPrefs = await SharedPreferences.getInstance();
      print('🔵 [SPLASH] SharedPreferences loaded | time: ${DateTime.now()}');

      final savedPhone = localPrefs.getString('staffPhoneNumber');
      final savedRegionId = localPrefs.getString('staffRegionId');
      print(
          '🔵 [SPLASH] savedPhone: $savedPhone | savedRegionId: $savedRegionId | time: ${DateTime.now()}');

      if (savedPhone == null || savedRegionId == null) {
        print(
            '🔴 [SPLASH] No saved credentials → navigating to LOGIN | time: ${DateTime.now()}');
        _navigateToLogin();
        return;
      }

      final routeIdList = localPrefs.getStringList('staffRouteId');
      final routeId =
          (routeIdList?.isNotEmpty ?? false) ? routeIdList!.first : null;
      print(
          '🔵 [SPLASH] routeIdList: $routeIdList | routeId: $routeId | time: ${DateTime.now()}');

      // Load staff details to restore staffId and other cached data
      print(
          '🔵 [SPLASH] Loading staff details from Firestore... | time: ${DateTime.now()}');
      try {
        await _storeManagerProvider?.loadSavedStaffDetails();
        print(
            '🔵 [SPLASH] Staff details loaded successfully | time: ${DateTime.now()}');
      } catch (e) {
        print(
            '🔴 [SPLASH] Error loading staff details: $e | time: ${DateTime.now()}');
        // Continue anyway — some features may still work
      }

      print('🔵 [SPLASH] Starting 500ms delay... | time: ${DateTime.now()}');
      await Future.delayed(const Duration(milliseconds: 500));
      print('🔵 [SPLASH] Delay complete | time: ${DateTime.now()}');

      if (mounted) {
        print(
            '🟢 [SPLASH] mounted=true → navigating to HOME | regionId: $savedRegionId | routeId: $routeId | time: ${DateTime.now()}');
        _navigateToHome(savedRegionId, routeId);
      } else {
        print(
            '🔴 [SPLASH] mounted=false → skipping navigation | time: ${DateTime.now()}');
      }
    } catch (e) {
      print('🔴 [SPLASH] _initializeApp() ERROR: $e | time: ${DateTime.now()}');
      _navigateToLogin();
    }
  }

  Future<void> _navigateToHome(String regionId, String? routeId) async {
    print(
        '🟢 [SPLASH] _navigateToHome() called | regionId: $regionId | routeId: $routeId | time: ${DateTime.now()}');
    if (!mounted) {
      print(
          '🔴 [SPLASH] _navigateToHome() aborted — not mounted | time: ${DateTime.now()}');
      return;
    }
    print(
        '🟢 [SPLASH] pushAndRemoveUntil → HomeScreenForStoreManagerWeb | time: ${DateTime.now()}');
    pushAndRemoveUntil(
      HomeScreenForStoreManagerWeb(
        regionId: regionId,
        routeId: routeId,
      ),
      context,
    );
    print('🟢 [SPLASH] pushAndRemoveUntil DONE | time: ${DateTime.now()}');
  }

  void _navigateToLogin() {
    print('🔴 [SPLASH] _navigateToLogin() called | time: ${DateTime.now()}');
    if (!mounted) {
      print(
          '🔴 [SPLASH] _navigateToLogin() aborted — not mounted | time: ${DateTime.now()}');
      return;
    }
    pushAndRemoveUntil(const LoginScreenForStoreManager(), context);
    print(
        '🔴 [SPLASH] pushAndRemoveUntil to Login DONE | time: ${DateTime.now()}');
  }

  @override
  void dispose() {
    print('🔵 [SPLASH] dispose() called | time: ${DateTime.now()}');
    _storeManagerProvider = null;
    _notificationProvider = null;
    prefs = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('🔵 [SPLASH] build() called | time: ${DateTime.now()}');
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
