import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:provider/provider.dart';
import 'package:riviere/Constants/navigator_key.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/assignedToMe_Screen.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/serviceRequestListScreen.dart';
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

      // 2. Request Notification Permission from User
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

      // App Terminated: App closed completely and opened via notification tap
      FirebaseMessaging.instance
          .getInitialMessage()
          .then((RemoteMessage? message) {
        if (message != null) {
          print(
              "🔔 FCM Notification tapped from Terminated state: ${message.data}");
          _handleNotificationClick(message);
        }
      });

      // App Foreground: Show local heads-up status bar notification banner
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print(
            "🔔 FCM Notification received in Foreground: ${message.notification?.title}");
        _showLocalNotificationBanner(message);
      });
    } catch (e) {
      print("⚠️ Error initializing FCM Notification listeners: $e");
    }

    // App in Background: Notification tapped while app is minimized
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("🔔 FCM Notification tapped in Background: ${message.data}");
      _handleNotificationClick(message);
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

  /// Handles notification tap and navigates directly based on User Role & Notification Type
  Future<void> _handleNotificationClick(RemoteMessage message) async {
    final Map<String, dynamic> data = message.data;
    final String? screen = data['screen'];
    final String notifType = (data['notification_type'] ?? '').toString().toUpperCase();

    print("🔔 Handling notification click. Data: $data, notifType: $notifType");

    if (screen == 'PHONE_ORDER_SCREEN' ||
        screen == 'TICKET_SCREEN' ||
        notifType == 'TICKET' ||
        notifType == 'PHONE_ORDER' ||
        screen != null) {
      try {
        final prefs = await SharedPreferences.getInstance();

        final String regionId = prefs.getString('regionId') ??
            prefs.getString('staffRegionId') ??
            prefs.getString('userRegionId') ??
            '';
        final String regionName = prefs.getString('region') ??
            prefs.getString('staffRegion') ??
            prefs.getString('userRegion') ??
            '';
        final String staffId = prefs.getString('userId') ??
            prefs.getString('staffId') ??
            prefs.getString('id') ??
            prefs.getString('commonPhoneNumber') ??
            '';
        final String staffName = prefs.getString('userName') ??
            prefs.getString('staffName') ??
            prefs.getString('user_name') ??
            'Staff';
        final String staffPhone = prefs.getString('phoneNumber') ??
            prefs.getString('staffPhone') ??
            prefs.getString('staffPhoneNumber') ??
            prefs.getString('userPhone') ??
            prefs.getString('commonPhoneNumber') ??
            '';

        // Safely extract route number
        String staffRoute = '';
        if (data['route_no'] != null && data['route_no'].toString().isNotEmpty) {
          staffRoute = data['route_no'].toString();
        } else {
          staffRoute = prefs.getString('route') ??
              prefs.getString('userRouteNumber') ??
              prefs.getString('userRoute') ??
              '';
          if (staffRoute.isEmpty) {
            try {
              final routeList = prefs.getStringList('routeString');
              if (routeList != null && routeList.isNotEmpty) {
                staffRoute = routeList.first;
              }
            } catch (_) {}
          }
        }

        // Safely extract routeId (could be String or List<String> in prefs)
        String routeId = '';
        try {
          routeId = prefs.getString('routeId') ?? '';
        } catch (_) {
          final list = prefs.getStringList('routeId');
          if (list != null && list.isNotEmpty) {
            routeId = list.first;
          }
        }
        if (routeId.isEmpty) {
          routeId = prefs.getString('userRouteId') ??
              prefs.getString('staffRouteId') ??
              '';
        }

        // Safely extract userRole
        String userRole = prefs.getString('job_role') ?? '';
        if (userRole.isEmpty) {
          userRole = prefs.getString('userDesignation') ?? '';
        }
        if (userRole.isEmpty) {
          userRole = prefs.getString('jobRole') ?? '';
        }
        if (userRole.isEmpty) {
          userRole = prefs.getString('Designation') ?? 'Salesman';
        }

        final String roleUpper = userRole.toUpperCase();
        final bool isSalesManager = roleUpper.contains('MANAGER') ||
            userRole.toLowerCase().contains('manager');
        final bool isSalesExecutive =
            roleUpper.contains('EXECUTIVE') || userRole == 'Sales Executive';
        final bool isDriver = roleUpper.contains('DRIVER') || userRole == 'Driver';
        final bool isSalesman = roleUpper.contains('SALESMAN') ||
            roleUpper.contains('SALES MAN') ||
            (!isSalesManager && !isSalesExecutive && !isDriver);

        final bool isTicketNotif = notifType == 'TICKET' || screen == 'TICKET_SCREEN';

        print(
            "🚀 FCM Tap Handler - Role: $userRole (isSM: $isSalesManager, isSalesman: $isSalesman, isDriver: $isDriver, isTicket: $isTicketNotif), Staff: $staffId, Route: $staffRoute");

        BuildContext? context = navigatorKey.currentContext;
        if (context == null && navigatorKey.currentState != null) {
          context = navigatorKey.currentState!.context;
        }

        // ==========================================
        // 1. SALES MANAGER (All Notifications)
        // ==========================================
        if (isSalesManager) {
          if (context != null) {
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

        // ==========================================
        // 2. TICKET NOTIFICATION CASE
        // ==========================================
        if (isTicketNotif) {
          // Salesman -> PendingTaskScreenForSalesMan
          if (isSalesman) {
            if (context != null) {
              try {
                final salesManPro =
                    Provider.of<SalesManProvider>(context, listen: false);
                final driverPro =
                    Provider.of<DriverProvider>(context, listen: false);
                final serviceRequestPro = Provider.of<Servicerequestcontrollers>(
                    context,
                    listen: false);

                serviceRequestPro.setCategory('Pending');
                salesManPro.fetchAssignedPendingTasks(
                    regionId, staffRoute, 'SALESMAN', staffId);
                salesManPro.fetchAssignedShiftedLocationTasks(staffId);
                serviceRequestPro.fetchPendingServiceRequests(
                    staffRoute, regionId);
                driverPro.fetchBottleProductIds();
              } catch (e) {
                print("⚠️ Error preparing Salesman ticket task screens: $e");
              }
            }

            if (navigatorKey.currentState != null) {
              navigatorKey.currentState!.push(
                MaterialPageRoute(
                  builder: (context) => PendingTaskScreenForSalesMan(
                    addedById: staffId,
                    addedbyName: staffName,
                    addedbyPhone: staffPhone,
                    addedRoute: staffRoute,
                    region: regionName,
                    regionId: regionId,
                    taskId: '',
                    fromWhere: 'SM',
                    routeId: routeId,
                  ),
                ),
              );
              return;
            }
          }

          // Sales Executive -> PendingTaskScreenForSalesMan (fromWhere: 'SE')
          if (isSalesExecutive) {
            if (context != null) {
              try {
                final saleExPro =
                    Provider.of<SalesExecutiveProvider>(context, listen: false);
                final driverPro =
                    Provider.of<DriverProvider>(context, listen: false);
                final salesmanPro =
                    Provider.of<SalesManProvider>(context, listen: false);
                final serviceRequestPro = Provider.of<Servicerequestcontrollers>(
                    context,
                    listen: false);

                await saleExPro.fetchDeliveriesCount(regionId, 'PENDING');
                salesmanPro.fetchAssignedPendingTasks(
                    regionId, '', 'SALES_EXECUTIVE', staffId);
                salesmanPro.fetchAssignedShiftedLocationTasks(staffId);
                driverPro.fetchBottleProductIds();
                serviceRequestPro.setCategory('Pending');
              } catch (e) {
                print("⚠️ Error preparing Sales Executive ticket task screens: $e");
              }
            }

            if (navigatorKey.currentState != null) {
              navigatorKey.currentState!.push(
                MaterialPageRoute(
                  builder: (context) => PendingTaskScreenForSalesMan(
                    addedById: staffId,
                    addedbyName: staffName,
                    addedbyPhone: staffPhone,
                    addedRoute: '',
                    region: regionName,
                    regionId: regionId,
                    taskId: '',
                    fromWhere: 'SE',
                    routeId: '',
                  ),
                ),
              );
              return;
            }
          }

          // Driver -> Driver Home Navigation Screen
          if (isDriver) {
            if (navigatorKey.currentState != null) {
              navigatorKey.currentState!.push(
                MaterialPageRoute(
                  builder: (context) => NavBarScreen_Driver(
                    userName: staffName,
                    userId: staffId,
                    userPhone: staffPhone,
                    userRouteNumber: staffRoute,
                    userRegionId: regionId,
                    userRegion: regionName,
                    userDesignation: userRole,
                    userRouteId: routeId,
                  ),
                ),
              );
              return;
            }
          }
        }

        // ==========================================
        // 3. PHONE ORDER NOTIFICATION CASE (Original Behavior Restored for Salesman & Driver)
        // ==========================================
        if (context != null) {
          try {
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

            if (regionName.isNotEmpty) {
              try {
                await salesExecutiveProvider.fetchCouponRegionWise(regionName);
              } catch (_) {}
            }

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
              } catch (_) {}
            }
          } catch (e) {
            print("⚠️ Error preparing PhoneOrderScreen: $e");
          }
        }

        if (navigatorKey.currentState != null) {
          final String selectedRoute = staffRoute;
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
      } catch (e) {
        print("❌ Error navigating on notification tap: $e");
      }
    }
  }
}
