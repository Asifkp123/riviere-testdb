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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeApp();
    });
  }

  Future<void> _initializeApp() async {
    try {
      _storeManagerProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);
      _notificationProvider =
          Provider.of<StoreManagerNotificationProvider>(context, listen: false);

      _storeManagerProvider?.cancelOngoingOperations();
      print('🛑 [SPLASH] cancelOngoingOperations called');

      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return;

      final localPrefs = await SharedPreferences.getInstance();
      prefs = localPrefs;

      final savedPhone = localPrefs.getString('staffPhoneNumber');
      final savedRegionId = localPrefs.getString('staffRegionId');

      print('🔍 [SPLASH] Saved phone: $savedPhone');
      print('🔍 [SPLASH] Saved regionId: $savedRegionId');

      if (!mounted) return;

      if (savedPhone != null &&
          savedPhone.isNotEmpty &&
          savedRegionId != null &&
          savedRegionId.isNotEmpty) {
        print(
            '✅ [SPLASH] Session found → navigating to HomeScreen immediately');

        await _navigateToHome(
          savedRegionId,
          localPrefs.getStringList('staffRouteId')?.isNotEmpty == true
              ? localPrefs.getStringList('staffRouteId')!.first
              : null,
        );

        _storeManagerProvider?.loadSavedStaffDetails();
        _notificationProvider?.fetchLowStockProducts();
      } else {
        print('ℹ️ [SPLASH] No session → Login screen');
        _navigateToLogin();
      }
    } catch (e) {
      debugPrint("InitializeApp Error: $e");
      if (mounted) _navigateToLogin();
    }
  }

  Future<void> _navigateToHome(String regionId, String? routeId) async {
    if (!mounted) return;
    pushAndRemoveUntil(
      HomeScreenForStoreManagerWeb(
        regionId: regionId,
        routeId: routeId,
      ),
      context,
    );
  }

  void _navigateToLogin() {
    if (!mounted) return;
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
