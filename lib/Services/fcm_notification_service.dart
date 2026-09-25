import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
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
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/focRequestsScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/discountPrice_Screen.dart';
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
    if (kIsWeb) return;
    if (_isInitialized) return;
    _isInitialized = true;

    // Auto-sync FCM Token for logged in staff
    syncStaffFcmToken();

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
          _handleNotificationClick(message, isInitialLaunch: true);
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
      _handleNotificationClick(message, isInitialLaunch: false);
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

  /// Automatically syncs current device FCM token to STAFF_DETAILS for currently logged in staff
  Future<void> syncStaffFcmToken() async {
    if (kIsWeb) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final staffId = prefs.getString('userId') ??
          prefs.getString('staffId') ??
          prefs.getString('id') ??
          prefs.getString('driverId');

      if (staffId != null && staffId.isNotEmpty) {
        final token = await FirebaseMessaging.instance.getToken();
        if (token != null && token.isNotEmpty) {
          await FirebaseFirestore.instance
              .collection("STAFF_DETAILS")
              .doc(staffId)
              .set({
            "FCM_ID": token,
            "FCM_ID_UPDATED_AT": FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
          print("✅ Auto-synced FCM Token for staff: $staffId ($token)");
        }
      }
    } catch (e) {
      print("⚠️ Error auto-syncing staff FCM token: $e");
    }
  }

  /// Handles notification tap and navigates directly based on User Role
  Future<void> _handleNotificationClick(
    RemoteMessage message, {
    bool isInitialLaunch = false,
  }) async {
    final Map<String, dynamic> data = message.data;
    final String? screen = data['screen'];
    final String notifType =
        (data['notification_type'] ?? '').toString().toUpperCase();

    print(
        "🔔 Handling notification click. Data: $data, notifType: $notifType, isInitialLaunch: $isInitialLaunch");

    // If app launched from Terminated state, wait for Splash screen Auth timer (2-2.5s) to finish home navigation
    if (isInitialLaunch) {
      print("⏳ Waiting for Splash screen authentication to finish...");
      await Future.delayed(const Duration(milliseconds: 2500));
    }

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

      // Safely extract route number - prioritize assigned route in SharedPreferences
      String staffRoute = prefs.getString('route') ??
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
      if (staffRoute.isEmpty &&
          data['route_no'] != null &&
          data['route_no'].toString().isNotEmpty) {
        staffRoute = data['route_no'].toString();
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
      final bool isDriver =
          roleUpper.contains('DRIVER') || userRole == 'Driver';
      final bool isSalesman = roleUpper.contains('SALESMAN') ||
          roleUpper.contains('SALES MAN') ||
          (!isSalesManager && !isSalesExecutive && !isDriver);

      final String screenVal =
          (data['screen'] ?? data['Screen'] ?? '').toString().toUpperCase();
      final String notifTypeVal = (data['notification_type'] ??
              data['notificationType'] ??
              data['type'] ??
              '')
          .toString()
          .toUpperCase();
      final String callTypeVal = (data['callType'] ?? data['call_type'] ?? '')
          .toString()
          .toUpperCase();
      final String titleVal = (data['notificationTitle'] ??
              data['title'] ??
              message.notification?.title ??
              '')
          .toString()
          .toUpperCase();
      final String reqTypeVal =
          (data['reqType'] ?? data['req_type'] ?? '').toString().toUpperCase();

      print(
          "🔍 [FCM Tap Payload] screen: '$screenVal', notifType: '$notifTypeVal', callType: '$callTypeVal', reqType: '$reqTypeVal', title: '$titleVal'");

      final bool isTicketOrRequest = notifTypeVal == 'TICKET' ||
          reqTypeVal == 'TICKET' ||
          callTypeVal.contains('CONNECTION') ||
          callTypeVal.contains('NEW_CONNECTION') ||
          callTypeVal.contains('OTHER') ||
          callTypeVal.contains('SHIFT') ||
          callTypeVal.contains('LOCATION') ||
          callTypeVal.contains('RETURN') ||
          callTypeVal.contains('SERVICE') ||
          callTypeVal.contains('COMPLAINT') ||
          callTypeVal.contains('CUSTOMER') ||
          callTypeVal.contains('EXISTING') ||
          callTypeVal.contains('DISCOUNT') ||
          callTypeVal.contains('WATER_PRICE') ||
          callTypeVal.contains('FOC') ||
          titleVal.contains('CUSTOMER') ||
          titleVal.contains('EXISTING') ||
          titleVal.contains('NEW CUSTOMER') ||
          titleVal.contains('EXISTING CUSTOMER') ||
          titleVal.contains('CONNECTION') ||
          titleVal.contains('OTHER') ||
          titleVal.contains('SHIFT') ||
          titleVal.contains('LOCATION') ||
          titleVal.contains('RETURN') ||
          titleVal.contains('SERVICE') ||
          titleVal.contains('COMPLAINT') ||
          titleVal.contains('TICKET') ||
          titleVal.contains('AGREEMENT') ||
          titleVal.contains('ASSIGNED') ||
          titleVal.contains('TASK') ||
          titleVal.contains('DISCOUNT') ||
          titleVal.contains('PRICE') ||
          titleVal.contains('FOC') ||
          titleVal.contains('NEW CONNECTION');

      final bool isPhoneOrder = !isTicketOrRequest &&
          (notifTypeVal == 'PHONE_ORDER' ||
              notifTypeVal == 'PHONEORDER' ||
              callTypeVal == 'PHONE_ORDER' ||
              callTypeVal == 'PHONEORDER' ||
              (screenVal == 'PHONE_ORDER_SCREEN' &&
                  notifTypeVal != 'TICKET' &&
                  reqTypeVal != 'TICKET') ||
              titleVal.contains('PHONE ORDER') ||
              titleVal.contains('PHONEORDER'));

      print(
          "🚀 FCM Tap Handler - Role: $userRole (isSM: $isSalesManager, isSalesExecutive: $isSalesExecutive, isSalesman: $isSalesman, isDriver: $isDriver, isPhoneOrder: $isPhoneOrder, isTicketOrRequest: $isTicketOrRequest), Staff: $staffId, Route: $staffRoute");

      BuildContext? context = navigatorKey.currentContext;
      if (context == null && navigatorKey.currentState != null) {
        context = navigatorKey.currentState!.context;
      }

      // ==========================================
      // 1. SALES MANAGER -> DiscountPriceScreen, FocRequestsScreen, or AssignedToMeScreen
      // ==========================================
      if (isSalesManager) {
        print(
            "📌 [FCM Tap] Handled by Sales Manager logic. callType: '$callTypeVal', title: '$titleVal'");

        // Case 1: Water Price Discount Request
        if (callTypeVal.contains("DISCOUNT") ||
            callTypeVal.contains("WATER_PRICE") ||
            titleVal.contains("WATER PRICE") ||
            titleVal.contains("DISCOUNT PRICE") ||
            titleVal.contains("PRICE CHANGE")) {
          print("🚀 [SM Tap] Navigating to DiscountPriceScreen");
          if (context != null) {
            try {
              final smHPro = Provider.of<SalesManagerHomeScreenProvider>(
                  context,
                  listen: false);
              DateTime day = DateTime.now();
              DateTime firstDate = DateTime(day.year, day.month, day.day);
              DateTime endDate = firstDate.add(const Duration(
                  hours: 23, seconds: 59, minutes: 59));
              smHPro.fetchDiscountPrice('PENDING', firstDate, endDate);
              smHPro.updateDiscountPrice('Pending');
              smHPro.setSelectedDiscountPriceType("WATER_PRICE");
              smHPro.fetchDiscountPriceOverView();
            } catch (e) {
              print(
                  "⚠️ Error preparing DiscountPriceScreen for Sales Manager: $e");
            }
          }

          if (navigatorKey.currentState != null) {
            print("✅ [SM Tap] Pushing DiscountPriceScreen");
            navigatorKey.currentState!.push(
              MaterialPageRoute(
                builder: (context) => DiscountPriceScreen(
                  regionId: regionId,
                ),
              ),
            );
            return;
          }
        }

        // Case 2 & 3: FOC Request or Monthly FOC Request
        if (callTypeVal.contains("FOC") || titleVal.contains("FOC")) {
          print("🚀 [SM Tap] Navigating to FocRequestsScreen");
          bool isMonthlyFoc = callTypeVal.contains("MONTHLY") ||
              callTypeVal.contains("MARKETING") ||
              callTypeVal.contains("M_FOC") ||
              titleVal.contains("MONTHLY") ||
              titleVal.contains("M-FOC");

          if (context != null) {
            try {
              MainProvider mainPro =
                  Provider.of<MainProvider>(context, listen: false);
              SalesManagerMainProvider salesManagerPro =
                  Provider.of<SalesManagerMainProvider>(context,
                      listen: false);

              salesManagerPro.selectedRoute = 'All';
              salesManagerPro.resetFocDate();
              mainPro.setFocScreenCategory('Pending');

              if (isMonthlyFoc) {
                salesManagerPro.setSelectedFocType('MARKETING_FOC');
              } else {
                salesManagerPro.setSelectedFocType('FOC');
              }

              DateTime day = DateTime.now();
              DateTime firstDate = DateTime(day.year, day.month, day.day);
              DateTime endDate = firstDate.add(const Duration(
                  hours: 23, seconds: 59, minutes: 59));

              if (isMonthlyFoc) {
                salesManagerPro.fetchMarketingFOCStatusWiseData(
                    regionName, 'PENDING', firstDate, endDate, context);
              } else {
                salesManagerPro.fetchFOCStatusWiseData(
                    regionName, 'PENDING', firstDate, endDate, context);
              }

              salesManagerPro.resetFocDate();
              salesManagerPro.getSalesManagerRoutesAndExecutives(regionId);
              salesManagerPro.selectRouteNumber("All",
                  displayName: 'All', type: 'route');
              salesManagerPro.fetchFOCRequestOverView(regionName);
            } catch (e) {
              print(
                  "⚠️ Error preparing FocRequestsScreen for Sales Manager: $e");
            }
          }

          if (navigatorKey.currentState != null) {
            print(
                "✅ [SM Tap] Pushing FocRequestsScreen (isMonthlyFoc: $isMonthlyFoc)");
            navigatorKey.currentState!.push(
              MaterialPageRoute(
                builder: (context) => FocRequestsScreen(
                  addedById: staffId,
                  addedByName: staffName,
                  addedByPhone: staffPhone,
                  addedRegion: regionName,
                  addedRegionId: regionId,
                ),
              ),
            );
            return;
          }
        }

        // Default Sales Manager Task Navigation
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
          print("✅ [SM Tap] Pushing AssignedToMeScreen");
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
      // 2. SALES EXECUTIVE -> PhoneOrderScreen or PendingTaskScreenForSalesMan
      // ==========================================
      if (isSalesExecutive) {
        print(
            "📌 [SE Tap] Handled by Sales Executive logic. isPhoneOrder = $isPhoneOrder");
        if (!isPhoneOrder) {
          print(
              "🚀 [SE Tap] Navigating to PendingTaskScreenForSalesMan (fromWhere: 'SE')");
          // Direct non-PHONE_ORDER notifications (TICKET, COMPLAINT, SHIFT_LOCATION, SERVICE_REQUEST, PRODUCT_RETURN, etc.) for Sales Executive to PendingTaskScreenForSalesMan
          if (context != null) {
            try {
              final saleExPro =
                  Provider.of<SalesExecutiveProvider>(context, listen: false);
              final driver =
                  Provider.of<DriverProvider>(context, listen: false);
              final salesmanPro =
                  Provider.of<SalesManProvider>(context, listen: false);
              final serviceReqPro = Provider.of<Servicerequestcontrollers>(
                  context,
                  listen: false);

              saleExPro.fetchDeliveriesCount(regionId, 'PENDING');
              salesmanPro.fetchAssignedPendingTasks(
                  regionId, '', 'SALES_EXECUTIVE', staffId);
              salesmanPro.fetchAssignedShiftedLocationTasks(staffId);
              driver.fetchBottleProductIds();
              serviceReqPro.setCategory('Pending');
            } catch (e) {
              print(
                  "⚠️ Error preparing Sales Executive PendingTaskScreenForSalesMan: $e");
            }
          }

          if (navigatorKey.currentState != null) {
            print(
                "✅ [SE Tap] Pushed PendingTaskScreenForSalesMan successfully");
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
          } else {
            print("❌ [SE Tap] navigatorKey.currentState is NULL!");
          }
        } else {
          print("🚀 [SE Tap] Navigating to PhoneOrderScreen");
        }

        // PHONE_ORDER notification case for Sales Executive
        String selectedRoute = staffRoute;
        if (context != null) {
          try {
            final salesManPro =
                Provider.of<SalesManProvider>(context, listen: false);
            final salesHomePro =
                Provider.of<SalesmenHomescreenProvider>(context, listen: false);
            final salesExecutiveProvider =
                Provider.of<SalesExecutiveProvider>(context, listen: false);

            salesManPro.setPhoneOrdersLoading(true);
            salesManPro.buildingSearchClear();
            DateTime now = DateTime.now();
            DateTime firstDate = DateTime(now.year, now.month, now.day);
            DateTime endDate = firstDate
                .add(const Duration(hours: 23, minutes: 59, seconds: 59));

            salesManPro.updatePhoneOrderDate(now);
            salesManPro.resetSaleState();

            if (regionName.isNotEmpty) {
              try {
                salesExecutiveProvider.fetchCouponRegionWise(regionName);
              } catch (_) {}
            }

            if (salesExecutiveProvider.homeSelectedRoute.isNotEmpty) {
              selectedRoute = salesExecutiveProvider.homeSelectedRoute;
            }

            salesManPro
                .fetchPhoneOrdersForSalesMan(
              regionId,
              'Sales Executive',
              selectedRoute,
              "PENDING",
              firstDate,
              endDate,
            )
                .then((_) {
              salesHomePro.selectCategoryPhoneOrder('Pending');
              salesManPro.markOrdersAsViewed(staffId);
              salesManPro.setPhoneOrdersLoading(false);
            }).catchError((e) {
              salesManPro.setPhoneOrdersLoading(false);
            });
          } catch (e) {
            print("⚠️ Error preparing Sales Executive PhoneOrderScreen: $e");
          }
        }

        if (navigatorKey.currentState != null) {
          print("✅ [SE Tap] Pushed PhoneOrderScreen successfully");
          navigatorKey.currentState!.push(
            MaterialPageRoute(
              builder: (context) => PhoneOrderScreen(
                addedByName: staffName,
                addedById: staffId,
                addedByPhone: staffPhone,
                userRouteNumber: selectedRoute,
                fromWhere: 'SALES_EXECUTIVE',
                userDesignation: 'Sales Executive',
                isFromPhoneOrder: 'YES',
              ),
            ),
          );
          return;
        } else {
          print("❌ [SE Tap] navigatorKey.currentState is NULL!");
        }
      }

      // ==========================================
      // 3. SALESMAN -> PendingTaskScreenForSalesMan or PhoneOrderScreen
      // ==========================================
      if (isSalesman) {
        if (!isPhoneOrder) {
          // Direct non-PHONE_ORDER notifications (TICKET, COMPLAINT, SHIFT_LOCATION, SERVICE_REQUEST, PRODUCT_RETURN, etc.) to PendingTaskScreenForSalesMan
          if (context != null) {
            try {
              final serviceReqPro = Provider.of<Servicerequestcontrollers>(
                  context,
                  listen: false);
              final salesmanPro =
                  Provider.of<SalesManProvider>(context, listen: false);
              final driverPro =
                  Provider.of<DriverProvider>(context, listen: false);

              serviceReqPro.setCategory('Pending');
              salesmanPro.fetchAssignedPendingTasks(
                  regionId, staffRoute, 'SALESMAN', staffId);
              salesmanPro.fetchAssignedShiftedLocationTasks(staffId);
              serviceReqPro.fetchPendingServiceRequests(staffRoute, regionId);
              driverPro.fetchBottleProductIds();
            } catch (e) {
              print(
                  "⚠️ Error preparing Salesman PendingTaskScreenForSalesMan: $e");
            }
          }

          if (navigatorKey.currentState != null) {
            String routeIdVal = '';
            try {
              final routeIdList = prefs.getStringList('routeId');
              if (routeIdList != null && routeIdList.isNotEmpty) {
                routeIdVal = routeIdList.first;
              }
            } catch (_) {}
            if (routeIdVal.isEmpty) {
              routeIdVal = prefs.getString('routeId') ??
                  prefs.getString('driverrouteId') ??
                  '';
            }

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
                  routeId: routeIdVal,
                ),
              ),
            );
            return;
          }
        }

        // PHONE_ORDER notification case for Salesman
        if (context != null) {
          try {
            final salesManPro =
                Provider.of<SalesManProvider>(context, listen: false);
            final salesHomePro =
                Provider.of<SalesmenHomescreenProvider>(context, listen: false);

            DateTime now = DateTime.now();
            DateTime firstDate = DateTime(now.year, now.month, now.day);
            DateTime endDate = firstDate
                .add(const Duration(hours: 23, minutes: 59, seconds: 59));

            salesManPro.buildingSearchClear();
            salesManPro.updatePhoneOrderDate(now);
            salesManPro.resetSaleState();

            salesManPro
                .fetchPhoneOrdersForSalesMan(
              regionId,
              userRole,
              staffRoute,
              "PENDING",
              firstDate,
              endDate,
            )
                .then((_) {
              salesHomePro.selectCategoryPhoneOrder('Pending');
              salesManPro.markOrdersAsViewed(staffId);
            }).catchError((e) {
              print("⚠️ Error prefetching Salesman phone orders: $e");
            });
          } catch (e) {
            print("⚠️ Error preparing Salesman PhoneOrderScreen: $e");
          }
        }

        if (navigatorKey.currentState != null) {
          navigatorKey.currentState!.push(
            MaterialPageRoute(
              builder: (context) => PhoneOrderScreen(
                addedByName: staffName,
                addedById: staffId,
                addedByPhone: staffPhone,
                userRouteNumber: staffRoute,
                fromWhere: 'SALESMAN',
                userDesignation: userRole,
                isFromPhoneOrder: 'YES',
              ),
            ),
          );
          return;
        }
      }

      // ==========================================
      // 4. DRIVER -> PhoneOrderScreen (for PHONE_ORDER) or NavBarScreen_Driver (App Home)
      // ==========================================
      if (isDriver) {
        final String driverRole = userRole.isNotEmpty ? userRole : 'Driver';

        if (isPhoneOrder) {
          print(
              "🔔 Driver Phone Order Notification Tapped -> Navigating immediately to PhoneOrderScreen");
          DateTime now = DateTime.now();
          DateTime firstDate = DateTime(now.year, now.month, now.day);
          DateTime endDate = firstDate
              .add(const Duration(hours: 23, minutes: 59, seconds: 59));

          if (context != null) {
            try {
              final salesManPro =
                  Provider.of<SalesManProvider>(context, listen: false);
              final salesHomePro = Provider.of<SalesmenHomescreenProvider>(
                  context,
                  listen: false);

              salesManPro.updatePhoneOrderDate(now);
              salesManPro.resetSaleState();

              salesManPro
                  .fetchPhoneOrdersForSalesMan(
                regionId,
                driverRole,
                staffRoute,
                "PENDING",
                firstDate,
                endDate,
              )
                  .then((_) {
                salesHomePro.selectCategoryPhoneOrder('Pending');
                salesManPro.markOrdersAsViewed(staffId);
              }).catchError((e) {
                print("⚠️ Error prefetching Driver phone orders: $e");
              });
            } catch (e) {
              print("⚠️ Error preparing Driver PhoneOrderScreen: $e");
            }
          }

          if (navigatorKey.currentState != null) {
            navigatorKey.currentState!.push(
              MaterialPageRoute(
                builder: (context) => PhoneOrderScreen(
                  addedByName: staffName,
                  addedById: staffId,
                  addedByPhone: staffPhone,
                  userRouteNumber: staffRoute,
                  fromWhere: 'DRIVER',
                  userDesignation: driverRole,
                  isFromPhoneOrder: 'YES',
                ),
              ),
            );
            return;
          }
        } else {
          // NON-PHONE_ORDER notification for Driver -> Navigate to App Home (NavBarScreen_Driver)
          print(
              "🔔 Driver Non-Phone Order Notification Tapped -> Navigating to NavBarScreen_Driver");
          String routeIdVal = '';
          try {
            final routeIdList = prefs.getStringList('routeId');
            if (routeIdList != null && routeIdList.isNotEmpty) {
              routeIdVal = routeIdList.first;
            }
          } catch (_) {}
          if (routeIdVal.isEmpty) {
            routeIdVal = prefs.getString('driverrouteId') ??
                prefs.getString('routeId') ??
                '';
          }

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
                  userDesignation: driverRole,
                  userRouteId: routeIdVal,
                ),
              ),
            );
            return;
          }
        }
      }
    } catch (e) {
      print("❌ Error navigating on notification tap: $e");
    }
  }
}
