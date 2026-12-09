// ignore_for_file: override_on_non_overriding_member
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riviere/utils/env_config.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/dashboardScreenMain.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/homePage.dart/home_page_customercare_manager.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/cc_manager_profile_provider.dart';
import 'package:riviere/Modules/Riviere/Controllers/driver_inspection_provider.dart';
import 'package:riviere/Modules/Store%20Operator/views/splashScreen/splashScreenForStoreOperator.dart';
import 'package:riviere/Modules/fleet_manager/auth/views/splash_screen_fleet_manager.dart';
import 'package:riviere/Services/fcm_notification_service.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/authProvider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/views/bulk_change_new/providers/bulk_customer_change_provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/authProviderForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/crmProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/salesProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/serviceAgreementProvider.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/authProviderForCashier.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/splashScreenForCustomer.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/authProviderForCustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/cc_profile_provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/backup.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/home_screen_provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/AdvancedSearch.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/authProviderForCashier.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/customerCareManagerDashboardProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/SplashScreen/splashScreenForCustomerCareManager.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/Provider/authProviderForDriver.dart';
import 'package:riviere/Modules/Driver/Provider/saleReportScreenController_Driver.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/authProviderForFM.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/authProviderForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/authProviderForHC.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Sales Manager (web)/controllers/salesManagerWebProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/authProviderForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/consumptionHistoryForSEProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/serviceAgreementControllerForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/sales_executive_profile_provider.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/authProviderForSalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_profile_provider.dart';
import 'package:riviere/Modules/Driver/Provider/driver_profile_provider.dart';
import 'package:riviere/Modules/SalesManager/controllers/notificationScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/Salesman/controllers/authProviderForSalesMan.dart';
// import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customersAdvancedSearchController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/authProviderForServiceTechnician.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
import 'package:riviere/Modules/stock_clear/stock_clearence_provider.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/authProviderForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dbProviderForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/inventoryScreenController.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'package:riviere/add_customer.dart';

import '../Modules/Customer Care (Web)/Controllers/mapProvider.dart';
import 'Constants/connectivity_service.dart';
import 'Constants/navigator_key.dart';
import 'Constants/web_splashscreen.dart';
import 'FORTESTING/ProviderForTest/TestProvider.dart';
import 'FORTESTING/loopScreen.dart';
import 'Modules/Admin(web)/controllers/databaseFuctionsController.dart';
import 'Modules/Admin(web)/views/consumptionAddingPortal/consumptionAddingPortalView.dart';
import 'Modules/Admin(web)/views/splashforAdmin.dart';
import 'Modules/Branch Manager (web)/Branch Controller/CRM_Provider.dart';
import 'Modules/Branch Manager (web)/Branch Controller/branchProvider.dart';
import 'Modules/Branch Manager (web)/Branch Controller/creditSettlementProviderBM.dart';
import 'Modules/Branch Manager (web)/Branch Controller/settlementReportProviderBM.dart';
import 'Modules/Branch Manager (web)/Providers/branch_manager_provider.dart';
import 'Modules/Branch Manager (web)/views/SplashScreen/splashScreenForBM.dart';
import 'Modules/Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'Modules/Cashier(Web)/Controllers/cashierSettlementProvider.dart';
import 'Modules/Cashier(Web)/Views/splashScreen/splashScreenForCashier_screen.dart';
import 'Modules/Customer App/Customer Controller/CustomerApp Controller.dart';
import 'Modules/Customer App/Customer Controller/subscriberController.dart';
import 'Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'Modules/Customer Care (Web)/Controllers/activityLogsProvider.dart';
import 'Modules/Customer Care (Web)/Controllers/callback_alert_provider.dart';
import 'Modules/Customer Care (Web)/Controllers/keyboard_manager.dart';
import 'Modules/Customer Care (Web)/Controllers/pendingTaskProviderNew.dart';
import 'Modules/Customer Care (Web)/Controllers/pendingTasksProvider.dart';
import 'Modules/Customer Care (Web)/Controllers/testPaginationProvider.dart';
import 'Modules/Customer Care Manager(web)/views/SplashScreen/splashScreenForCustomerCareManager.dart';
import 'Modules/Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/Finance Manager(Web)/Controllers/fm_profile_provider.dart';
import 'Modules/Cashier(Web)/Controllers/cashier_profile_provider.dart';
import 'Modules/Finance Manager(Web)/views/splashScreenForFinanceManager.dart';
import 'Modules/General Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'Modules/General Manager(Web)/Views/profile/controller/gm_profile_provider.dart';
import 'Modules/Branch Manager (web)/views/profile/controller/bm_profile_provider.dart';
import 'Modules/Admin(web)/views/profile/controller/admin_profile_provider.dart';
import 'Modules/General Manager(Web)/Controllers/generalcontroller.dart';
import 'Modules/General Manager(Web)/Controllers/serviceAgreementControllerGM.dart';
import 'Modules/General Manager(Web)/Views/LoginScreen/splashScreenForGM.dart';
import 'Modules/Head Cashier/Controllers/HeadCashierMainProvider.dart';
import 'Modules/Head Cashier/Controllers/hc_profile_provider.dart';
import 'Modules/Head Cashier/views/splashScreenForHeadCasher/splashScreenForHeadCasher.dart';
import 'Modules/NEWPAGEDATA.dart';
import 'Modules/Riviere/Controllers/authProviderForRiviere.dart';
import 'Modules/Riviere/Views/splashScreenForRiviere.dart';
import 'Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/SalesManagerReportController.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'Modules/SalesManager/controllers/serviceAgrementSEController.dart';
import 'Modules/SalesReport/salesReportP.dart';
import 'Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'Modules/Salesman/controllers/salesManProvider.dart';
import 'Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'Modules/Salesman/views/splashScreen/splashScreenForSalesMan.dart';
// import 'Modules/Salesman/widgets/rejected_phone_order_auto_fix_page.dart';
import 'Modules/Service Technician/Providers/serviceTechnicianProvider.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/Store Operator/Provider/DbProviderForStoreOperator.dart';
import 'Modules/Store Operator/Provider/StoreOperator_provider.dart';
import 'Modules/Store Operator/Provider/damageController.dart';
import 'Modules/stock_clear/stocke clearence portal.dart';
import 'Modules/store manager (Web)/Controllers/StoreManagerNotificationController.dart';
import 'Modules/store manager (Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'Modules/store manager (Web)/Controllers/store_manager_web_controller.dart';
import 'Modules/store manager (Web)/views/web_splashscreen.dart';
import 'Providers/MainProvider.dart';
import 'Providers/ServiceAgrementProvider.dart';
// import 'customer_payment_issue_portal.dart';
import 'utils/performance_monitor.dart';
import 'utils/firebase_perf_helpers.dart';
import 'package:riviere/Modules/fleet_manager/auth/controllers/auth_provider_fleet_manager.dart';
import 'package:riviere/Modules/fleet_manager/dashboard/controllers/fleet_manager_dashboard_provider.dart';
import 'package:riviere/Modules/fleet_manager/checklist/controllers/fleet_manager_checklist_provider.dart';

// const String moduleName = String.fromEnvironment('MODULE_NAME');
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

//   if (kIsWeb) {{
//       await Firebase.initializeApp(
//           options: const FirebaseOptions(
//
//               /// store manager
// //               apiKey: "AIzaSyCP0Ip8aeMqlVudRvwtepJJI95AUjj30tY",
// //               authDomain: "riviere-store-manger.firebaseapp.com",
// //               projectId: "riviere-store-manger",
// //               storageBucket: "riviere-store-manger.firebasestorage.app",
// //               messagingSenderId: "611686621927",
// //               appId: "1:611686621927:web:ec3647f61dc6f0983eb842",
// //               measurementId: "G-4936NHLNK7"
//               //
//               apiKey: "AIzaSyBF5Lbjln0YHVhgVFjJXWx-JmyuWMGjoo0",
//               authDomain: "riviere-a1ff4.firebaseapp.com",
//               projectId: "riviere-a1ff4",
//               storageBucket: "riviere-a1ff4.firebasestorage.app",
//               messagingSenderId: "286707382981",
//               appId: "1:286707382981:web:7298337c5f310494ffceac",
//               measurementId: "G-1QNGDN12YY",
//               databaseURL:
//                   "https://riviere-a1ff4-default-rtdb.firebaseio.com"));
//
//
//
//     }
//   html.window.history.pushState(null, '', html.window.location.href);
//   html.window.onPopState.listen((event) {
//     html.window.history.pushState(null, '', html.window.location.href);
//   });
//
//   }

  const bool useTestDb = EnvConfig.useTestDb;

  const FirebaseOptions prodWebOptions = FirebaseOptions(
    apiKey: "AIzaSyBF5Lbjln0YHVhgVFjJXWx-JmyuWMGjoo0",
    authDomain: "riviere-a1ff4.firebaseapp.com",
    projectId: "riviere-a1ff4",
    storageBucket: "riviere-a1ff4.firebasestorage.app",
    messagingSenderId: "286707382981",
    appId: "1:286707382981:web:7298337c5f310494ffceac",
    measurementId: "G-1QNGDN12YY",
    databaseURL: EnvConfig.prodDatabaseUrl,
  );

  const FirebaseOptions testFirebaseOptions = FirebaseOptions(
    apiKey: "AIzaSyCY9d4rVbVUYjDsSM0nc3p7ol_GWs8T7oU",
    authDomain: "riviere-test-59dd9.firebaseapp.com",
    projectId: "riviere-test-59dd9",
    storageBucket: "riviere-test-59dd9.firebasestorage.app",
    messagingSenderId: "341214619034",
    appId: "1:341214619034:web:2ba1d66f4f3e1c149e0623",
    measurementId: "G-X4G3VPX8FJ",
    databaseURL: EnvConfig.testDatabaseUrl,
  );

  if (kIsWeb) {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: useTestDb ? testFirebaseOptions : prodWebOptions,
      );
    }

    // // ✅ Block browser back button
    // html.window.history.pushState(null, '', html.window.location.href);
    // html.window.onPopState.listen((event) {
    //   html.window.history.pushState(null, '', html.window.location.href);
    // });
  } else {
    if (Firebase.apps.isEmpty) {
      try {
        if (useTestDb && defaultTargetPlatform != TargetPlatform.android) {
          await Firebase.initializeApp(options: testFirebaseOptions);
        } else {
          // On Android, debug builds use android/app/src/debug/google-services.json
          // (riviere-test-59dd9) and release builds use android/app/google-services.json (riviere-a1ff4).
          await Firebase.initializeApp();
        }
      } on FirebaseException catch (e) {
        if (e.code != 'duplicate-app') rethrow;
      }
    }
    FirebaseDatabase.instance.databaseURL = EnvConfig.databaseUrl;

    await FirebasePerformanceMonitor.startTrace('app_initialization');

    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    bool weWantFatalErrorRecording = true;

    // FlutterError.onError = (errorDetails) {
    //   if (weWantFatalErrorRecording) {
    //     FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    //   }
    // };
    FlutterError.onError = (errorDetails) {
      final exception = errorDetails.exception;
      final isNetworkError = exception is SocketException ||
          exception is HttpException ||
          exception is HandshakeException ||
          exception is TlsException ||
          exception.toString().contains('HandshakeException') ||
          exception.toString().contains('DECODE_ERROR') ||
          exception.toString().contains('CERTIFICATE_VERIFY_FAILED') ||
          exception.toString().contains('Connection reset') ||
          exception.toString().contains('Connection closed') ||
          exception.toString().contains('statusCode: 404') ||
          exception.toString().contains('HTTP request failed') ||
          exception.toString().contains('ClientException') ||
          exception.toString().contains('Failed to load font');

      if (isNetworkError) {
        // network glitch — log only, don't crash
        FirebaseCrashlytics.instance.recordError(
          exception,
          errorDetails.stack,
          fatal: false,
        );
      } else if (weWantFatalErrorRecording) {
        FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
      }
    };
    // PlatformDispatcher.instance.onError = (error, stack) {
    //   FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    //   return true;
    // };
    PlatformDispatcher.instance.onError = (error, stack) {
      final isNetworkError = error is SocketException ||
          error is HttpException ||
          error is HandshakeException ||
          error is TlsException ||
          error.toString().contains('HandshakeException') ||
          error.toString().contains('DECODE_ERROR') ||
          error.toString().contains('CERTIFICATE_VERIFY_FAILED') ||
          error.toString().contains('Connection reset') ||
          error.toString().contains('Connection closed') ||
          error.toString().contains('ClientException');

      FirebaseCrashlytics.instance.recordError(
        error,
        stack,
        fatal: !isNetworkError,
      );
      return true; // handled, app won't crash either way
    };
    FirebaseDatabase database = FirebaseDatabase.instance;
    database.setPersistenceEnabled(true);
    database.setPersistenceCacheSizeBytes(10000000);

    // NotificationService notificationService = NotificationService();
    // await notificationService.initialize();
    FirebaseFirestore.instance.settings =
    const Settings(persistenceEnabled: true);
  }

  // Firebase App Check (Unenforced/Monitoring mode until all clients update).
  // For Web, pass --dart-define=RECAPTCHA_V3_SITE_KEY=<your-site-key> or set it below.
  try {
    const recaptchaSiteKey = String.fromEnvironment('RECAPTCHA_V3_SITE_KEY');
    if (!kIsWeb) {
      await FirebaseAppCheck.instance.activate(
        androidProvider:
        kDebugMode ? AndroidProvider.debug : AndroidProvider.playIntegrity,
        appleProvider:
        kDebugMode ? AppleProvider.debug : AppleProvider.appAttest,
      );
    } else if (recaptchaSiteKey.isNotEmpty) {
      await FirebaseAppCheck.instance.activate(
        webProvider: ReCaptchaV3Provider(recaptchaSiteKey),
      );
    }
  } catch (e) {
    debugPrint('Firebase App Check activation failed: $e');
  }

  await FirebasePerformanceMonitor.stopTrace('app_initialization');

  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
      create: (context) => PaginationProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ReportsProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => MainProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesExecutiveProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesmenHomescreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementProviderForSalesMan(),
    ),
    ChangeNotifierProvider(
      create: (context) => SaleReportScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => PaginationScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => StoreManagerProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => CustomerStatusScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => CustomerDetailsProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesExecutiveHomeScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesmanProvider_SalesManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesExecutiveScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => RouteProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceTechProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesManagerHomeScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesManagerWebProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => DriverProviderForSalesManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => NotificationScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => FinanceManagerProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => DashboardScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => CashierProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => LoginScreenProviderFM(),
    ),
    ChangeNotifierProvider(
      create: (context) => HeadCashierDashboardScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => HeadCashierProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => StoreManagerWebProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => DashboardScreenProviderForStoreManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => InventoryScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AdminProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => BulkCustomerChangeNewProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => DashboardScreenProviderForAdmin(),
    ),
    ChangeNotifierProvider(
      create: (context) => AdminWebProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AdminProviderTwo(),
    ),
    ChangeNotifierProvider(
      create: (context) => HomeScreenProviderForCC(),
    ),
    ChangeNotifierProvider(
      create: (context) => HomeScreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => BranchProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => InventoryProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementProviderForSalesMan(),
    ),
    ChangeNotifierProvider(
      create: (context) => DashboardScreenProviderForBM(),
    ),
    ChangeNotifierProvider(
      create: (context) => SideBarProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => CRMProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => CustomerProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceArgmntProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SubscriberProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceArgmntProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementSEProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => GeneralProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => DashboardScreenProviderForGM(),
    ),
    ChangeNotifierProvider(
      create: (context) => LoginProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesProviderGM(),
    ),
    ChangeNotifierProvider(
      create: (context) => SideBarProviderForGM(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementProviderGM(),
    ),
    ChangeNotifierProvider(
      create: (context) => CreatephoneorderscreenProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => DriverProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SaleReportScreenProviderForDriver(),
    ),
    ChangeNotifierProvider(
      create: (context) => StoreOperator_provider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementProviderForSE(),
    ),
    ChangeNotifierProvider(
      create: (context) => PendingTaskProviderNew(),
    ),
    // ChangeNotifierProvider(
    //   create: (context) => DatabaseFunctionProvider(),
    // ),
    ChangeNotifierProvider(
      create: (context) => SalesManagerReportProvider(),
    ),
    ChangeNotifierProvider(create: (context) => AuthProviderForRiviere()),
    ChangeNotifierProvider(create: (context) => DriverInspectionProvider()),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForAdmin(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForSE(),
    ),
    ChangeNotifierProvider(
      create: (context) => ConsumptionHistoryForSEProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => CustomersAdvancedSearchProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForSalesMan(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForDriver(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForServiceTechnician(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForStoreOperator(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForSalesManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForBM(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForFM(),
    ),
    ChangeNotifierProvider(
      create: (context) => FMProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForGM(),
    ),
    ChangeNotifierProvider(
      create: (context) => BMProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => GMProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForHC(),
    ),
    ChangeNotifierProvider(
      create: (context) => HCProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForStoreManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => CustomerCareProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesManagerProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => DriverProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesExecutiveProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForCashier(),
    ),
    ChangeNotifierProvider(
      create: (context) => CashierProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AdminProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForCustomerCare(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForCustomerCareManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => CustomerCareManagerDashboardProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => CCManagerProfileProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => CustomerCareWebMainProvider(),
    ),
    //copy of customer care web main provider
    ChangeNotifierProvider(
      create: (context) => CustomerCareWebProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesManagerMainProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => PaginationProviderTest(),
    ),
    ChangeNotifierProxyProvider<SalesExecutiveProvider, SalesManProvider>(
      create: (context) =>
          SalesManProvider(context.read<SalesExecutiveProvider>()),
      update: (context, salesExecutiveProvider, previous) =>
      previous!..update(salesExecutiveProvider),
    ),
    ChangeNotifierProvider(
      create: (_) => MobileNumberProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => DbProviderForStoreOperator(),
    ),
    ChangeNotifierProvider(
      create: (context) => ActivityLogsProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => DBProviderForStoreManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => PendingTasksProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => HeadCashierMainProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => CashierSettlementProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForServiceTechnician(),
    ),
    ChangeNotifierProvider(
      create: (context) => MapProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => Servicerequestcontrollers(),
    ),
    ChangeNotifierProvider(
      create: (context) => FinanaceManagerMainProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => StoreManagerNotificationProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => MapProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => Servicerequestcontrollers(),
    ),
    ChangeNotifierProvider(
      create: (context) => FinanaceManagerMainProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => StoreManagerNotificationProvider(),
    ),
    ChangeNotifierProvider(create: (context) => ServiceTechnicianProvider()),
    ChangeNotifierProvider(create: (context) => ForTestProvider()),
    ChangeNotifierProvider(create: (context) => CallbackAlertProvider()),
    ChangeNotifierProvider(create: (context) => BranchManagerProvider()),
    ChangeNotifierProvider(create: (context) => BranchManagerSalesProvider()),
    ChangeNotifierProvider(create: (context) => SettlementReportProviderBM()),
    ChangeNotifierProvider(create: (context) => CreditSettlementProviderBM()),
    ChangeNotifierProvider(create: (context) => CRM_Prov()),
    ChangeNotifierProvider(create: (context) => StockClearProvider()),
    ChangeNotifierProvider(create: (context) => DatabaseFunctionProviders()),
    ChangeNotifierProvider(create: (context) => Damagecontroller()),

    ChangeNotifierProvider(
      create: (context) => AuthProviderFleetManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => FleetManagerDashboardProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => FleetManagerChecklistProvider(),
    ),
  ], child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    ConnectivityService().listen();
    if (!kIsWeb) {
      FcmNotificationService().initNotificationListeners();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (context, child) {
          return MaterialApp(
            navigatorKey: navigatorKey,
            scrollBehavior: kIsWeb ? PreventHistoryScrollingBehavior() : null,
            debugShowCheckedModeBanner: false,
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(1.0)),
                child: KeyboardManager(
                  child: child!,
                ),
              );
            },
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),

            //storeoperator
            //salesexecutive
            //salesmanl
            //salesmanager
            //Driver
            //Riviere

            // home:SplashScreenForStoreOperator(),
            // home: SplashScreenForStoreManager(),
            // home: StockClearPortal(),
            // home: const SplashScreenForSE(),
            // home: DashboardScreenForBM(),
            // home: SplashScreenForSalesManager(),
            // home: const SplashScreenForDrixver(),
            // home: const StockCalculationLogsMonitoringScreen(regionId: '1739871736669000'),
            // home: const LoginScreenForSalesManagerWeb(),
            // home: LoginScreenForStoreOperator(addedById: '', addedByName: '', addedByPhone: '',),
            //  home: const SplashScreen(),/// CUSTOMER CARE
            // home: const SplashScreenForCustomerCareManager(),
            // home: SplashScreenForServiceTechnician(),
            // home: SplashScreenForCashier(),
            // home: SplashScreenForSalesMan(),
            // home: SplashScreenForCashier(),
            // home: SplashScreenForHeadCashier(),
            // home: SplashScreenForFinanceManager(),
            // home: SplashScreenForGM(),
            // home: SplashScreenForBranchManager(),
            // home: const SplashScreenForRiviere(),
            // home: const RejectedPhoneOrderAutoFixPage(),
            // home: LoginScreen(),
            // home: SplashScreenForRiviere(),
            // home: SplashScreenForRiviere(),
            // home: SplashScreenForRiviere(),
            // home: LoginScreen(),
            // home: SplashScreenForRiviere(),
            // home: const SplashScreenForRiviere(),
            // home: LoopScreen(),
            // home: LoopScreen(),
            // home: LoginScreenForDriver(addedById:'',),
            // home: SalesManagerNavBarScreen(addedByName: '',addedById: '',addedByPhone: '',salesmanRegion: '',),
            // home: const SplashScreenForAdmin(),
            // home: const PendingTasksDashboard(),
            // home: const HomePageForCustomerCareManager(),
            // home: AdvancedSearch(),
            // home:  const LoopScreen(),
            // home:  const LoginScreenForCustomerCareManager(),
            // home: LoginScreenForCustomerCare(),
            // home: HomeScreenForAdmin(addedById: '',addedByName: '',addedByPhone: '',),
            // home: LoginScreenForCashier(),
            // home: LoginScreenForHC(),
            // home: ResponsiveXListDetailApp(),
            // home: HomeScreen_CustomerCare(),
            // home: LoginScreenForStoreManager(),
            // home: PendingTaskCallTypeDescription(),
            // home: SplashScreenForCustomerApp(),
            // home: SplashScreenForServiceTechnician(),
            // home: PhoneOrderAutoFixPage(),
            // home: StockTransferReportPage(),
            // home: StockSalesReportPage(),
            // home: const DayRouteSalesPage(),
            // home: const ConsumptionAddingPortalView(),
            //  home: SplashScreenFleetManager(),
          );
        });
  }
}

class NoBouncingScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics();
  }

  @override
  Widget buildViewportChrome(
      BuildContext context, Widget child, AxisDirection axisDirection) {
    return child;
  }
}

class PreventHistoryScrollingBehavior extends MaterialScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics();
  }

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.stylus,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.unknown,
  };

  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }

  @override
  bool shouldNotify(ScrollBehavior oldDelegate) {
    return true;
  }

  @override
  bool platformNavigation(
      PointerScrollEvent event, HorizontalDragGestureRecognizer? drag) {
    return false;
  }
}

// riviere-store-manger