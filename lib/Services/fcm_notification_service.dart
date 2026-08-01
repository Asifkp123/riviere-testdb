import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:provider/provider.dart';
import 'package:riviere/Constants/navigator_key.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/assignedToMe_Screen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FcmNotificationService {
  static final FcmNotificationService _instance =
      FcmNotificationService._internal();
  factory FcmNotificationService() => _instance;
  FcmNotificationService._internal();

  bool _isInitialized = false;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// Initializes FCM listeners and requests notification permission from user
  void initNotificationListeners() async {
    if (_isInitialized) return;
    _isInitialized = true;

    try {
      // 1. Initialize Local Notification Plugin & Android High Importance Channel
      const AndroidInitializationSettings androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const InitializationSettings initSettings = InitializationSettings(
        android: androidSettings,
        iOS: DarwinInitializationSettings(),
      );

      await _localNotifications.initialize(
        initSettings,
        onDidReceiveNotificationResponse: (NotificationResponse response) {
          print("🔔 Local notification tapped in Foreground");
          if (response.payload != null && response.payload!.isNotEmpty) {
            try {
              final Map<String, dynamic> dataMap =
                  Map<String, dynamic>.from(jsonDecode(response.payload!));
              _handleNotificationClick(RemoteMessage(data: dataMap));
            } catch (e) {
              print("⚠️ Error parsing local notification payload: $e");
            }
          }
        },
      );

      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'high_importance_channel',
        'High Importance Notifications',
        description: 'This channel is used for important push notifications.',
        importance: Importance.high,
      );

      await _localNotifications
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);

      // 2. Request Notification Permission from User (Prompts permission dialog on Android 13+ & iOS)
      NotificationSettings settings =
          await FirebaseMessaging.instance.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      print(
          '🔔 User Notification Permission Status: ${settings.authorizationStatus}');

      // 3. Enable Foreground Notification Presentation Options
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    } catch (e) {
      print('⚠️ Error requesting notification permission: $e');
    }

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

    // 3. App Foreground: Show local heads-up status bar notification banner
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print(
          "🔔 FCM Notification received in Foreground: ${message.notification?.title}");
      _showLocalNotificationBanner(message);
    });
  }

  /// Shows status bar push notification banner when app is open in Foreground
  void _showLocalNotificationBanner(RemoteMessage message) {
    final notification = message.notification;
    if (notification == null) return;

    _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          channelDescription:
              'This channel is used for important push notifications.',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: jsonEncode(message.data),
    );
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
        final String regionName =
            prefs.getString('region') ?? prefs.getString('staffRegion') ?? '';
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
        final String userRole = prefs.getString('job_role') ??
            prefs.getString('userDesignation') ??
            prefs.getString('jobRole') ??
            'Driver';

        final String roleUpper = userRole.toUpperCase();
        final bool isSalesManager = roleUpper.contains('MANAGER') ||
            roleUpper.contains('SALES MANAGER') ||
            roleUpper.contains('SALES_MANAGER') ||
            userRole.toLowerCase().contains('manager');

        print(
            "🚀 FCM Tap Handler - Role: $userRole (isSalesManager: $isSalesManager), Staff: $staffId, Region: $regionId");

        final context = navigatorKey.currentContext;
        if (context != null) {
          final salesManPro =
              Provider.of<SalesManProvider>(context, listen: false);
          final salesHomePro =
              Provider.of<SalesmenHomescreenProvider>(context, listen: false);
          final salesExecutiveProvider =
              Provider.of<SalesExecutiveProvider>(context, listen: false);

          salesManPro.buildingSearchClear();

          DateTime now = DateTime.now();
          DateTime firstDate = DateTime(now.year, now.month, now.day);
          DateTime endDate = firstDate
              .add(const Duration(hours: 23, minutes: 59, seconds: 59));

          salesManPro.updatePhoneOrderDate(now);
          salesManPro.resetSaleState();

          if (isSalesManager) {
            print(
                "🚀 Sales Manager notification tap: opening AssignedToMeScreen for $staffId");
            try {
              final mainProvider =
                  Provider.of<MainProvider>(context, listen: false);
              final sPro = Provider.of<SalesManagerHomeScreenProvider>(context,
                  listen: false);

              mainProvider.setRouteForAssignedToMeCategory("Pending");
              sPro.setTodayFilter();
              await sPro.fetchCustomerTask(staffId);
            } catch (e) {
              print("⚠️ Error fetching customer tasks for Sales Manager: $e");
            }

            if (navigatorKey.currentState != null) {
              navigatorKey.currentState!.push(
                MaterialPageRoute(
                  builder: (context) => AssignedToMeScreen(
                    addedById: staffId,
                    addedByName: staffName,
                    addedByPhone: staffPhone,
                    addedRegion: regionName,
                    regionId: regionId,
                  ),
                ),
              );
              return;
            }
          }

          if (regionName.isNotEmpty) {
            try {
              await salesExecutiveProvider.fetchCouponRegionWise(regionName);
            } catch (e) {
              print("⚠️ Error fetching coupon region wise: $e");
            }
          }

          final bool isSalesExecutive =
              roleUpper.contains('EXECUTIVE') || userRole == 'Sales Executive';

          final String selectedRoute = staffRoute.isNotEmpty
              ? staffRoute
              : (salesExecutiveProvider.homeSelectedRoute.isNotEmpty
                  ? salesExecutiveProvider.homeSelectedRoute
                  : '');

          if (isSalesExecutive) {
            await salesManPro.fetchPhoneOrdersForSalesMan(
              regionId,
              'Sales Executive',
              selectedRoute,
              "PENDING",
              firstDate,
              endDate,
            );
          } else {
            await salesManPro.fetchPhoneOrdersForSalesMan(
              regionId,
              userRole,
              staffRoute,
              "PENDING",
              firstDate,
              endDate,
            );
          }

          salesHomePro.selectCategoryPhoneOrder('Pending');

          if (staffId.isNotEmpty) {
            try {
              await salesManPro.markOrdersAsViewed(staffId);
            } catch (e) {
              print("⚠️ Error marking orders as viewed: $e");
            }
          }

          if (navigatorKey.currentState != null) {
            navigatorKey.currentState!.push(
              MaterialPageRoute(
                builder: (context) => PhoneOrderScreen(
                  addedById: staffId,
                  addedByName: staffName,
                  addedByPhone: staffPhone,
                  userRouteNumber:
                      selectedRoute.isNotEmpty ? selectedRoute : staffRoute,
                  fromWhere: isSalesExecutive
                      ? 'SALES_EXECUTIVE'
                      : (roleUpper.contains('DRIVER') ? 'DRIVER' : 'SALESMAN'),
                  userDesignation:
                      isSalesExecutive ? 'Sales Executive' : userRole,
                  isFromPhoneOrder: 'YES',
                ),
              ),
            );
            return;
          }
        }

        // Fallback navigation if context is null
        if (navigatorKey.currentState != null) {
          if (isSalesManager) {
            navigatorKey.currentState!.push(
              MaterialPageRoute(
                builder: (context) => AssignedToMeScreen(
                  addedById: staffId,
                  addedByName: staffName,
                  addedByPhone: staffPhone,
                  addedRegion: regionName,
                  regionId: regionId,
                ),
              ),
            );
          } else {
            navigatorKey.currentState!.push(
              MaterialPageRoute(
                builder: (context) => PhoneOrderScreen(
                  addedById: staffId,
                  addedByName: staffName,
                  addedByPhone: staffPhone,
                  userRouteNumber: staffRoute,
                  fromWhere: 'NOTIFICATION',
                  userDesignation: userRole,
                  isFromPhoneOrder: 'YES',
                ),
              ),
            );
          }
        }
      } catch (e) {
        print("❌ Error navigating on notification tap: $e");
      }
    }
  }
}
