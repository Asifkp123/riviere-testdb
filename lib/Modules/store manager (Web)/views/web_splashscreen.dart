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

  // ⭐ Instance variables
  SharedPreferences? prefs;
  StoreManagerWebProvider? _storeManagerProvider;
  StoreManagerNotificationProvider? _notificationProvider;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  // ⭐ Renamed and improved
  Future<void> _initializeApp() async {
    try {
      // Initial delay
      await Future.delayed(Duration(seconds: 2));

      // ⭐ Check mounted after delay
      if (!mounted) return;

      // Load SharedPreferences
      prefs = await SharedPreferences.getInstance();

      // ⭐ Check mounted after async operation
      if (!mounted) return;

      // ⭐ Save provider references ONCE
      _storeManagerProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);
      _notificationProvider =
          Provider.of<StoreManagerNotificationProvider>(context, listen: false);

      // Get saved data
      String? savedPhone = prefs!.getString('staffPhoneNumber');
      String? savedRegionId = prefs!.getString('staffRegionId');
      List<String>? routeIdList = prefs!.getStringList('staffRouteId');
      String? routeId = routeIdList?.isNotEmpty == true ? routeIdList!.first : null;

      print('Debug Values:');
      print('savedPhone = $savedPhone');
      print('savedRegionId = $savedRegionId');
      print('routeIdList = $routeIdList');
      print('routeId (first from list) = $routeId');

      // ⭐ Check mounted before navigation
      if (!mounted) return;

      // Check if user is logged in
      if (savedPhone != null &&
          savedPhone.isNotEmpty &&
          savedRegionId != null &&
          savedRegionId.isNotEmpty) {

        print('User is logged in, navigating to home screen');
        await _navigateToHome(savedRegionId, routeId);

      } else {
        print('User not logged in, going to login screen');
        _navigateToLogin();
      }

    } catch (e) {
      print('Error in splash screen: $e');
      if (mounted) {
        _navigateToLogin();
      }
    }
  }

  // ⭐ Separate navigation functions
  Future<void> _navigateToHome(String regionId, String? routeId) async {
    try {
      // ⭐ Use saved provider references - not context!
      _notificationProvider?.fetchLowStockProducts();

      // ⭐ Check mounted before async call
      if (!mounted) return;

      await _storeManagerProvider?.loadSavedStaffDetails();

      // ⭐ Check mounted after async call
      if (!mounted) return;

      pushAndRemoveUntil(
        HomeScreenForStoreManagerWeb(
          regionId: regionId,
          routeId: routeId,
        ),
        context,
      );

    } catch (providerError) {
      print('Provider error: $providerError');

      // ⭐ Check mounted before navigation
      if (!mounted) return;

      pushAndRemoveUntil(
        HomeScreenForStoreManagerWeb(
          regionId: regionId,
          routeId: routeId,
        ),
        context,
      );
    }
  }

  void _navigateToLogin() {
    if (!mounted) return;

    pushAndRemoveUntil(LoginScreenForStoreManager(), context);
  }

  @override
  void dispose() {
    // ⭐ Clean up all references - NO context access!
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