import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/navigator_key.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FcmNotificationService {
  static final FcmNotificationService _instance =
      FcmNotificationService._internal();
  factory FcmNotificationService() => _instance;
  FcmNotificationService._internal();

  bool _isInitialized = false;

  /// Initializes FCM listeners for Background, Terminated, and Foreground tap events
  void initNotificationListeners() {
    if (_isInitialized) return;
    _isInitialized = true;

    // 1. App in Background: Notification tapped while app is minimized
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("🔔 FCM Notification tapped in Background: ${message.data}");
      _handleNotificationClick(message);
    });

    // 2. App Terminated: App closed completely and opened via notification tap
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        print(
            "🔔 FCM Notification tapped from Terminated state: ${message.data}");
        _handleNotificationClick(message);
      }
    });

    // 3. App Foreground: Notification received while app is actively being used
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print(
          "🔔 FCM Notification received in Foreground: ${message.notification?.title}");
      _showForegroundSnackBar(message);
    });
  }

  /// Handles notification tap and navigates directly to PhoneOrderScreen
  Future<void> _handleNotificationClick(RemoteMessage message) async {
    final Map<String, dynamic> data = message.data;
    final String? screen = data['screen'];

    if (screen == 'PHONE_ORDER_SCREEN') {
      try {
        final prefs = await SharedPreferences.getInstance();
        final String regionId = prefs.getString('regionId') ??
            prefs.getString('staffRegionId') ??
            '';
        final String staffId = prefs.getString('staffId') ??
            prefs.getString('userId') ??
            prefs.getString('commonPhoneNumber') ??
            '';
        final String staffName = prefs.getString('staffName') ??
            prefs.getString('userName') ??
            'Staff';
        final String staffPhone = prefs.getString('staffPhone') ??
            prefs.getString('staffPhoneNumber') ??
            prefs.getString('userPhone') ??
            prefs.getString('commonPhoneNumber') ??
            '';
        final String staffRoute = data['route_no'] ??
            prefs.getString('userRouteNumber') ??
            prefs.getString('route') ??
            '';
        final String userRole = prefs.getString('userDesignation') ??
            prefs.getString('jobRole') ??
            prefs.getString('job_role') ??
            'Driver';

        print(
            "🚀 Fetching PENDING Phone Orders for Route: $staffRoute, Region: $regionId");

        final context = navigatorKey.currentContext;
        if (context != null) {
          final salesManPro =
              Provider.of<SalesManProvider>(context, listen: false);
          final salesHomePro =
              Provider.of<SalesmenHomescreenProvider>(context, listen: false);

          DateTime now = DateTime.now();
          DateTime firstDate = DateTime(now.year, now.month, now.day);
          DateTime endDate = firstDate
              .add(const Duration(hours: 23, minutes: 59, seconds: 59));

          salesManPro.updatePhoneOrderDate(now);
          salesManPro.resetSaleState();
          salesHomePro.selectCategoryPhoneOrder('Pending');

          if (regionId.isNotEmpty && staffRoute.isNotEmpty) {
            await salesManPro.fetchPhoneOrdersForSalesMan(
              regionId,
              userRole,
              staffRoute,
              "PENDING",
              firstDate,
              endDate,
            );
          }
        }

        if (navigatorKey.currentState != null) {
          navigatorKey.currentState!.push(
            MaterialPageRoute(
              builder: (context) => PhoneOrderScreen(
                addedById: staffId,
                addedByName: staffName,
                addedByPhone: staffPhone,
                userRouteNumber: staffRoute,
                fromWhere: userRole == 'Driver' ? 'DRIVER' : 'SALESMAN',
                userDesignation: userRole,
                isFromPhoneOrder: 'true',
              ),
            ),
          );
        } else {
          print(
              "⚠️ navigatorKey.currentState is null. Retrying in 1 second...");
          Future.delayed(const Duration(seconds: 1), () {
            navigatorKey.currentState?.push(
              MaterialPageRoute(
                builder: (context) => PhoneOrderScreen(
                  addedById: staffId,
                  addedByName: staffName,
                  addedByPhone: staffPhone,
                  userRouteNumber: staffRoute,
                  fromWhere: 'NOTIFICATION',
                  userDesignation: userRole,
                  isFromPhoneOrder: 'true',
                ),
              ),
            );
          });
        }
      } catch (e) {
        print("❌ Error navigating on notification tap: $e");
      }
    }
  }

  /// Displays an in-app banner/SnackBar when notification arrives in Foreground
  void _showForegroundSnackBar(RemoteMessage message) {
    final context = navigatorKey.currentContext;
    if (context != null) {
      final title = message.notification?.title ?? "New Notification";
      final body = message.notification?.body ?? "";

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white)),
              Text(body, style: const TextStyle(color: Colors.white70)),
            ],
          ),
          backgroundColor: Colors.blueAccent,
          duration: const Duration(seconds: 4),
          action: SnackBarAction(
            label: "VIEW",
            textColor: Colors.white,
            onPressed: () {
              _handleNotificationClick(message);
            },
          ),
        ),
      );
    }
  }
}
