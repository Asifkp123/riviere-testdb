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
      // Initialize providers first so prefetching works
      _storeManagerProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);
      _notificationProvider =
          Provider.of<StoreManagerNotificationProvider>(context, listen: false);

      // Start fetching data in the background while showing the splash screen
      // final Future<void> dataLoading = _prefetchData();

      await Future.delayed(const Duration(seconds: 1));

      if (!mounted) return;

      final localPrefs = await SharedPreferences.getInstance();
      prefs = localPrefs;

      final savedPhone = localPrefs.getString('staffPhoneNumber');
      final savedRegionId = localPrefs.getString('staffRegionId');
      final routeIdList = localPrefs.getStringList('staffRouteId');

      final routeId = (routeIdList != null && routeIdList.isNotEmpty)
          ? routeIdList.first
          : null;

      if (!mounted) return;

      if (savedPhone != null &&
          savedPhone.isNotEmpty &&
          savedRegionId != null &&
          savedRegionId.isNotEmpty) {
        // Wait for prefetching to complete if it hasn't already
        // await dataLoading;
        await _navigateToHome(savedRegionId, routeId);
      } else {
        _navigateToLogin();
      }
    } catch (e) {
      if (mounted) {
        _navigateToLogin();
      }
    }
  }

  Future<void> _prefetchData() async {
    try {
      // These are non-UI blocking background fetches
      await Future.wait([
        _notificationProvider?.fetchLowStockProducts() ?? Future.value(),
        _storeManagerProvider?.loadSavedStaffDetails() ?? Future.value(),
      ]);
    } catch (e) {
      print('Prefetching error: $e');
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
