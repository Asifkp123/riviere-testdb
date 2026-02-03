
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/web_splashscreen.dart';
import 'package:riviere/FORTESTING/loopScreen.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/authProvider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/reports_provider.dart';
import 'package:riviere/Modules/Admin(web)/views/LoginScreen/loginScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/homeScreen/home_screen.dart';
import 'package:riviere/Modules/Admin(web)/views/splashforAdmin.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/authProviderForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/crmProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/salesProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/serviceAgreementProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/SplashScreen/splashScreenForBM.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/authProviderForCashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/cashierMainHome_screen.dart';
import 'package:riviere/Modules/Customer%20App/views/Login%20Screen/SplashScreen.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/authProviderForCustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/backup.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/home_screen_provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/HomeScreen_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/LoginScreen/loginScreenForCustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/authProviderForCashier.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/customerCareManagerDashboardProvider.dart';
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
import 'package:riviere/Modules/Sales%20Executive/controller/authProviderForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/serviceAgreementControllerForSE.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/authProviderForSalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/notificationScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/splashScreen/splashScreenForSalesManager.dart';
import 'package:riviere/Modules/Salesman/controllers/authProviderForSalesMan.dart';
// import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/authProviderForServiceTechnician.dart';
import 'package:riviere/Modules/Service%20Technician/views/splashScreen/splashScreenForServiceTechnician.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/authProviderForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dbProviderForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/inventoryScreenController.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import 'package:riviere/add_customer.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/pendingTaskNewSctructure/pending_tasks_new_dashboard.dart';

import '../Modules/Customer Care (Web)/Controllers/mapProvider.dart';
import 'Constants/myColors.dart';
import 'FORTESTING/ProviderForTest/TestProvider.dart';
import 'FORTESTING/loopScreen.dart';
import 'Modules/Branch Manager (web)/Branch Controller/branchProvider.dart';
import 'Modules/Branch Manager (web)/Providers/branch_manager_provider.dart';
import 'Modules/Branch Manager (web)/views/DashboardScreen/dashboardScreenMain.dart';
import 'Modules/Branch Manager (web)/views/HomeScreen/homeScreen.dart';
import 'Modules/Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'Modules/Cashier(Web)/Controllers/cashierSettlementProvider.dart';

import 'Modules/Cashier(Web)/Views/splashScreen/splashScreenForCashier_screen.dart';
import 'Modules/Customer App/Customer Controller/CustomerApp Controller.dart';
import 'Modules/Customer App/Customer Controller/subscriberController.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/splashScreenForCustomer.dart';
import 'Modules/Customer App/views/Login Screen/addLocationScreen.dart';
import 'Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'Modules/Customer Care (Web)/Controllers/activityLogsProvider.dart';
import 'Modules/Customer Care (Web)/Controllers/callback_alert_provider.dart';
import 'Modules/Customer Care (Web)/Controllers/pendingTaskProviderNew.dart';
import 'Modules/Customer Care (Web)/Controllers/pendingTasksProvider.dart';
import 'Modules/Customer Care (Web)/Controllers/testPaginationProvider.dart';
import 'Modules/Customer Care (Web)/views/AdvancedSearch.dart';
import 'Modules/Customer Care (Web)/views/PendingTasksForCustomerCare/pendingTaskCallBackFor_CC.dart';
import 'Modules/Customer Care (Web)/views/Pending_task_CC_new_design/callType_description_widgets.dart';
import 'Modules/Customer Care (Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';
import 'Modules/Customer Care (Web)/views/loginScreen_CustomerCare.dart';
import 'Modules/Customer Care (Web)/views/pendingTaskNewSctructure/pending_tasks_new_dashboard.dart';
import 'Modules/Customer Care (Web)/views/serviceAgrementScreen/service_agremen_screen.dart';
import 'Modules/Customer Care Manager(web)/views/LoginScreen/loginScreenForCustomerCareManager.dart';
import 'Modules/Customer Care Manager(web)/views/SplashScreen/splashScreenForCustomerCareManager.dart';
import 'Modules/Driver/views/splashScreen/splashScreenForDriver.dart';
import 'Modules/Driver/views/loginScreen/loginScreenForDriver.dart';

import 'Modules/Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/Finance Manager(Web)/views/DashboardScreen/homeScreen.dart';
import 'Modules/Finance Manager(Web)/views/splashScreenForFinanceManager.dart';
import 'Modules/General Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'Modules/General Manager(Web)/Controllers/generalcontroller.dart';
import 'Modules/General Manager(Web)/Controllers/serviceAgreementControllerGM.dart';
import 'Modules/General Manager(Web)/Views/LoginScreen/loginScreenForGM.dart';
import 'Modules/General Manager(Web)/Views/LoginScreen/splashScreenForGM.dart';
import 'Modules/Head Cashier/Controllers/HeadCashierMainProvider.dart';
import 'Modules/Head Cashier/views/LoginScreen/loginScreenForHC.dart';
import 'Modules/Head Cashier/views/splashScreenForHeadCasher/splashScreenForHeadCasher.dart';
import 'Modules/Head Cashier/views/DashboardScreen/homeScreenForHeadCashier.dart';
import 'Modules/Riviere/Controllers/authProviderForRiviere.dart';
import 'Modules/Riviere/Views/splashScreenForRiviere.dart';
import 'Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import 'Modules/Sales Executive/splashScreenForSE.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/SalesManagerReportController.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'Modules/SalesManager/controllers/serviceAgrementSEController.dart';
import 'Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'Modules/Salesman/controllers/salesManProvider.dart';
import 'Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'Modules/Salesman/views/homeScreen/views/InvoiceScreen.dart';
import 'Modules/Salesman/views/splashScreen/splashScreenForSalesMan.dart';
import 'Modules/Service Technician/Providers/serviceTechnicianProvider.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/Store Manager/views/navBar_storeManager/navBar_StoreManager.dart';
import 'Modules/Store Operator/Provider/DbProviderForStoreOperator.dart';
import 'Modules/Store Operator/Provider/StoreOperator_provider.dart';
import 'Modules/Store Operator/views/loginScreen/loginScreenForStoreOperator.dart';
import 'Modules/Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'Modules/Store Operator/views/splashScreen/splashScreenForStoreOperator.dart';
import 'Modules/store manager (Web)/Controllers/StoreManagerNotificationController.dart';
import 'Modules/store manager (Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'Modules/store manager (Web)/Controllers/store_manager_web_controller.dart';
import 'Modules/store manager (Web)/views/LoginScreen/loginScreenForStoreManager.dart';
import 'Modules/store manager (Web)/views/Stock Transfer/dailyClosingPageForStoreManager.dart';
import 'Modules/store manager (Web)/views/Stock Transfer/transfer_storeweb.dart';
import 'Modules/store manager (Web)/views/homeScreen/home_screen.dart';
import 'Modules/store manager (Web)/views/web_splashscreen.dart';
import 'Providers/MainProvider.dart';
import 'Providers/ServiceAgrementProvider.dart';
import 'Modules/store manager (Web)/views/web_splashscreen.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';
import 'dart:io';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// const String moduleName = String.fromEnvironment('MODULE_NAME');
void main() async {
  // html.window.history.pushState(null, '', html.window.location.href);
  // html.window.onPopState.listen((event) {
  //   html.window.history.pushState(null, '', html.window.location.href);
  // });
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

  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyBF5Lbjln0YHVhgVFjJXWx-JmyuWMGjoo0",
        authDomain: "riviere-a1ff4.firebaseapp.com",
        projectId: "riviere-a1ff4",
        storageBucket: "riviere-a1ff4.firebasestorage.app",
        messagingSenderId: "286707382981",
        appId: "1:286707382981:web:7298337c5f310494ffceac",
        measurementId: "G-1QNGDN12YY",
        databaseURL: "https://riviere-a1ff4-default-rtdb.firebaseio.com",
      ),
    );

    // // ✅ Block browser back button
    // html.window.history.pushState(null, '', html.window.location.href);
    // html.window.onPopState.listen((event) {
    //   html.window.history.pushState(null, '', html.window.location.href);
    // });
  } else {
    await Firebase.initializeApp();
    FirebaseDatabase.instance.databaseURL =
    "https://riviere-a1ff4-default-rtdb.firebaseio.com";

    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    bool weWantFatalErrorRecording = true;

    FlutterError.onError = (errorDetails) {
      if (weWantFatalErrorRecording) {
        FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
      }
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };

    FirebaseDatabase database = FirebaseDatabase.instance;
    database.setPersistenceEnabled(true);
    database.setPersistenceCacheSizeBytes(10000000);

    // NotificationService notificationService = NotificationService();
    // await notificationService.initialize();
    FirebaseFirestore.instance.settings =
    const Settings(persistenceEnabled: false);
  }

  runApp(
      MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (context) => PaginationProvider(),),
            ChangeNotifierProvider(create: (context) => ReportsProvider(),),
            ChangeNotifierProvider(create: (context) => MainProvider(),),
            ChangeNotifierProvider(create: (context) => SalesExecutiveProvider(),),
            ChangeNotifierProvider(create: (context) => SalesmenHomescreenProvider(),),
            ChangeNotifierProvider(create: (context) => ServiceAgreementProviderForSalesMan(),),
            ChangeNotifierProvider(create: (context) => SaleReportScreenProvider(),),
            ChangeNotifierProvider(create: (context) => PaginationScreenProvider(),),
            ChangeNotifierProvider(create: (context) => StoreManagerProvider(),),
            ChangeNotifierProvider(create: (context) => CustomerStatusScreenProvider(),),
            ChangeNotifierProvider(create: (context) => CustomerDetailsProvider(),),
            ChangeNotifierProvider(create: (context) => SalesExecutiveHomeScreenProvider(),),
            ChangeNotifierProvider(create: (context) => SalesmanProvider_SalesManager(),),
            ChangeNotifierProvider(create: (context) => SalesExecutiveScreenProvider(),),
            ChangeNotifierProvider(create: (context) => RouteProvider(),),
            ChangeNotifierProvider(create: (context) => ServiceTechProvider(),),
            ChangeNotifierProvider(create: (context) => SalesManagerHomeScreenProvider(),),
            ChangeNotifierProvider(create: (context) => DriverProviderForSalesManager(),),
            ChangeNotifierProvider(create: (context) => NotificationScreenProvider(),),
            ChangeNotifierProvider(create: (context) => FinanceManagerProvider(),),
            ChangeNotifierProvider(create: (context) => DashboardScreenProvider(),),
            ChangeNotifierProvider(create: (context) => CashierProvider(),),
            ChangeNotifierProvider(create: (context) => LoginScreenProviderFM(),),
            ChangeNotifierProvider(create: (context) => HeadCashierDashboardScreenProvider(),),
            ChangeNotifierProvider(create: (context) => HeadCashierProvider(),),
            ChangeNotifierProvider(create: (context) => StoreManagerWebProvider(),),
            ChangeNotifierProvider(create: (context) => DashboardScreenProviderForStoreManager(),),
            ChangeNotifierProvider(create: (context) => InventoryScreenProvider(),),
            ChangeNotifierProvider(create: (context) => AdminProvider(),),
            ChangeNotifierProvider(create: (context) => DashboardScreenProviderForAdmin(),),
            ChangeNotifierProvider(create: (context) => AdminWebProvider(),),
            ChangeNotifierProvider(create: (context) => AdminProviderTwo(),),
            ChangeNotifierProvider(create: (context) => HomeScreenProviderForCC(),),
            ChangeNotifierProvider(create: (context) => HomeScreenProvider(),),
            ChangeNotifierProvider(create: (context) => BranchProvider(),),
            ChangeNotifierProvider(create: (context) => InventoryProvider(),),
            ChangeNotifierProvider(create: (context) => ServiceAgreementProviderForSalesMan(),),
            ChangeNotifierProvider(create: (context) => DashboardScreenProviderForBM(),),
            ChangeNotifierProvider(create: (context) => SideBarProvider(),),
            ChangeNotifierProvider(create: (context) => SalesProvider(),),
            ChangeNotifierProvider(create: (context) => CRMProvider(),),
            ChangeNotifierProvider(create: (context) => CustomerProvider(),),
            ChangeNotifierProvider(create: (context) => ServiceArgmntProvider(),),
            ChangeNotifierProvider(create: (context) => SubscriberProvider(),),
        ChangeNotifierProvider(create: (context) => ServiceArgmntProvider(),),
            ChangeNotifierProvider(create: (context) => ServiceAgreementSEProvider(),),
            ChangeNotifierProvider(create: (context) => GeneralProvider(),),
            ChangeNotifierProvider(create: (context) => DashboardScreenProviderForGM(),),
            ChangeNotifierProvider(create: (context) => LoginProvider(),),
            ChangeNotifierProvider(create: (context) => SalesProviderGM(),),
            ChangeNotifierProvider(create: (context) => SideBarProviderForGM(),),
            ChangeNotifierProvider(create: (context) => ServiceAgreementProviderGM(),),
            ChangeNotifierProvider(create: (context) => CreatephoneorderscreenProvider(),),
            ChangeNotifierProvider(create: (context) => DriverProvider(),),
            ChangeNotifierProvider(create: (context) => SaleReportScreenProviderForDriver(),),
            ChangeNotifierProvider(create: (context) => StoreOperator_provider(),),
            ChangeNotifierProvider(create: (context) => ServiceAgreementProviderForSE(),),
            ChangeNotifierProvider(create: (context) => PendingTaskProviderNew(),),
            // ChangeNotifierProvider(
            //   create: (context) => DatabaseFunctionProvider(),
            // ),
            ChangeNotifierProvider(create: (context) => SalesManagerReportProvider(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForRiviere()),
            ChangeNotifierProvider(create: (context) => AuthProviderForAdmin(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForSE(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForSalesMan(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForDriver(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForServiceTechnician(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForStoreOperator(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForSalesManager(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForBM(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForFM(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForGM(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForHC(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForStoreManager(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForCashier(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForCustomerCare(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForCustomerCareManager(),),
            ChangeNotifierProvider(create: (context) => CustomerCareManagerDashboardProvider(),),
            ChangeNotifierProvider(create: (context) => CustomerCareWebMainProvider(),),
            //copy of customer care web main provider
            ChangeNotifierProvider(create: (context) => CustomerCareWebProvider(),),
            ChangeNotifierProvider(create: (context) => SalesManagerMainProvider(),),
            ChangeNotifierProvider(create: (context) => PaginationProviderTest(),),
            ChangeNotifierProxyProvider<SalesExecutiveProvider, SalesManProvider>(create: (context) => SalesManProvider(context.read<SalesExecutiveProvider>()), update: (context, salesExecutiveProvider, previous) => previous!..update(salesExecutiveProvider),),
            ChangeNotifierProvider(create: (_) => MobileNumberProvider(),),
            ChangeNotifierProvider(create: (context) => DbProviderForStoreOperator(),),
            ChangeNotifierProvider(create: (context) => ActivityLogsProvider(),),
            ChangeNotifierProvider(create: (context) => DBProviderForStoreManager(),),
            ChangeNotifierProvider(create: (context) => PendingTasksProvider(),),
            ChangeNotifierProvider(create: (context) => ServiceAgreementProvider(),),
            ChangeNotifierProvider(create: (context) => HeadCashierMainProvider(),),
            ChangeNotifierProvider(create: (context) => CashierSettlementProvider(),),
            ChangeNotifierProvider(create: (context) => AuthProviderForServiceTechnician(),),
            ChangeNotifierProvider(create: (context) => MapProvider(),),
            ChangeNotifierProvider(create: (context) => Servicerequestcontrollers(),),
            ChangeNotifierProvider(create: (context) => FinanaceManagerMainProvider(),),
            ChangeNotifierProvider(create: (context) => StoreManagerNotificationProvider(),),
            ChangeNotifierProvider(create: (context) => ServiceTechnicianProvider()),
            ChangeNotifierProvider(create: (context) => ForTestProvider()),
            ChangeNotifierProvider(create: (context) => CallbackAlertProvider()),
            ChangeNotifierProvider(create: (context) => BranchManagerProvider()),
            ChangeNotifierProvider(create: (context) => BranchManagerSalesProvider()),
          ], child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  List<ConnectivityResult> _connectionStatus = [ConnectivityResult.none];
  final Connectivity _connectivity = Connectivity();
  bool _isShowingSnackBar = false;
  Timer? _debounceTimer;
  @override
  void initState() {
    super.initState();
    _initConnectivity();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }


  // Rest of _MyAppState remains unchanged
  Future<void> _initConnectivity() async {
    late List<ConnectivityResult> result;
    try {
      result = await _connectivity.checkConnectivity();
    } catch (e) {
      if (kDebugMode) {
        print('Could not check connectivity status: $e');
      }
      result = [ConnectivityResult.none];
    }

    if (!mounted) return;

    await _updateConnectionStatus(result);
  }

  Future<bool> _checkInternetAccess() async {
    if (kIsWeb) return true;
    try {
      final result = await InternetAddress.lookup('www.google.com')
          .timeout(const Duration(seconds: 5));
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    } on TimeoutException catch (_) {
      return false;
    }
  }

  Future<bool> _checkFirebaseConnection() async {
    try {
      final DatabaseReference ref = FirebaseDatabase.instance.ref();
      final DatabaseEvent event = await ref
          .child('.info/connected')
          .once()
          .timeout(const Duration(seconds: 5));
      return event.snapshot.value == true;
    } catch (e) {
      if (kDebugMode) {
        print('Firebase connection check failed: $e');
      }
      return false;
    }
  }
  Future<void> _updateConnectionStatus(List<ConnectivityResult> result) async {
    bool hasInternet = await _checkInternetAccess();

    if (result.contains(ConnectivityResult.none) || !hasInternet) {
      await _showConnectivityOverlay(
        "No connection",
        Colors.grey.shade900,
        Icons.wifi_off,
      );
    } else {
      await _showConnectivityOverlay(
        "Back online",
        blue2C3F,
        Icons.wifi,
        autoHide: true,
      );
    }
  }

  Future<void>  _showConnectivityOverlay(
      String message,
      Color bgColor,
      IconData icon, {
        bool autoHide = false,
      }) async {
    final overlay = navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _connectivityOverlayEntry?.remove();
    _connectivityOverlayEntry = null;

    _connectivityOverlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 30,
        left: 16,
        right: 16,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [

                Expanded(
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(_connectivityOverlayEntry!);

    if (autoHide) {
      Future.delayed(const Duration(seconds: 3), () {
        _connectivityOverlayEntry?.remove();
        _connectivityOverlayEntry = null;
      });
    }
  }


  // Future<void> _shoe = false}) async {
  //   final context wConnectivitySnackBar(String message, Color bgColor, IconData icon,
  //   //     {bool autoHid= navigatorKey.currentContext;
  //   if (context == null) return;
  //
  //   // Hide any current snackbar before showing updated one
  //   ScaffoldMessenger.of(context).hideCurrentSnackBar();
  //
  //   final snackBar = SnackBar(padding: EdgeInsets.symmetric(vertical: 6),
  //     content: Center(child: Text(message, style:  GoogleFonts.poppins(color: Colors.white,fontWeight: FontWeight.w500))),
  //     backgroundColor: bgColor,
  //     duration: autoHide ? const Duration(seconds: 3) : const Duration(days: 1),
  //     behavior: SnackBarBehavior.fixed,
  //   );
  //
  //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
  // }

  OverlayEntry? _connectivityOverlayEntry;
  //
  // Future<void> _showConnectivitySnackBar(
  //     String message,
  //     Color bgColor,
  //     IconData icon, {
  //       bool autoHide = false,
  //     }) async {
  //   final context = navigatorKey.currentContext;
  //   if (context == null) return;
  //
  //   // Remove existing overlay if any
  //   _connectivityOverlayEntry?.remove();
  //   _connectivityOverlayEntry = null;
  //
  //   final overlay = Overlay.of(context);
  //   if (overlay == null) return;
  //
  //   _connectivityOverlayEntry = OverlayEntry(
  //     builder: (context) => Positioned(
  //       top: MediaQuery.of(context).padding.top + 10, // Safe top
  //       left: 16,
  //       right: 16,
  //       child: Material(
  //         color: Colors.transparent,
  //         child: Container(
  //           padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
  //           decoration: BoxDecoration(
  //             color: bgColor,
  //             borderRadius: BorderRadius.circular(8),
  //             boxShadow: const [
  //               BoxShadow(
  //                 color: Colors.black26,
  //                 blurRadius: 6,
  //                 offset: Offset(0, 2),
  //               ),
  //             ],
  //           ),
  //           child: Row(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Icon(icon, color: Colors.white, size: 20),
  //               const SizedBox(width: 8),
  //               Expanded(
  //                 child: Text(
  //                   message,
  //                   textAlign: TextAlign.center,
  //                   style: GoogleFonts.poppins(
  //                     color: Colors.white,
  //                     fontWeight: FontWeight.w500,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  //
  //   overlay.insert(_connectivityOverlayEntry!);
  //
  //   if (autoHide) {
  //     Future.delayed(const Duration(seconds: 3), () {
  //       _connectivityOverlayEntry?.remove();
  //       _connectivityOverlayEntry = null;
  //     });
  //   }
  // }


  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (context, child) {
          return MaterialApp(
            navigatorKey: navigatorKey, // ✅ ADD THIS

            scrollBehavior: kIsWeb ? PreventHistoryScrollingBehavior() : null,
            debugShowCheckedModeBanner: false,
            builder: (context, child) {
              return MediaQuery(data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)), child: child!,);
            },
            theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), useMaterial3: true,),
            //storeoperator
            //salesexecutive
            //salesman
            //salesmanager
            //servicetechnician
            //Driver
            //Riviere
            //
            // home:SplashScreenForStoreOperator(),
            // home: SplashScreenForStoreManager(),
            // home: const SplashScreenForSE(),
            // home:DashboardScreenForBM(),
            // home:SplashScreenForSalesManager(),
            // home: const SplashScreenForDriver(),
            // home: SplashScreenForSalesMan(),
            home: SplashScreenForRiviere(),
            // home: LoginScreenForStoreOperator(addedById: '', addedByName: '', addedByPhone: '',),
            // home: const SplashScreenForSE(),
            //  home: const SplashScreen(),
            // home: const SplashScreenForSalesMan(),
            // home: SplasehScreenForServiceTechnician(),
            // home:SplashScreenForCashier(),
              // home:SplashScreenForBranchManager(),
            // home:SplashScreenForSalesMan(),
            // home:SplashScreenForCashier(),
            // home: SplashScreenForHeadCashier(),
            // home:SplashScreenForFinanceManager(),
            // home:SplashScreenForGM(),
            // home: LoginScreen(),
            // home: LoopScreen(),
            // home: LoginScreenForDriver(addedById:'',),
            // home: SalesManagerNavBarScreen(addedByName: '',addedById: '',addedByPhone: '',sa`lesmanRegion: '',),
            // home: const LoopScreen(),
            // home: SplashScreenForAdmin(),
            // home:  const LoopScreen(),
            // home:  const LoginScreenForCustomerCareManager(),
            // home: LoginScreenForCustomerCare(),
            //  home: SplashScreenForAdmin(),
            // home: HomeScreenForAdmin(addedById: '',addedByName: '',addedByPhone: '',),
            // home: LoginScreenForCashier(),
            // home: LoginScreenForHC(),
            //  home:  ResponsiveX`ListDetailApp(),
            //  home:  const PendingTasksDashboard(),
            //  home: const HomePageForCustomerCareManager(),
            //  home: AdvancedSearch(),
            //  home:/ HomeScreen_CustomerCare(),
            // home:LoginScreenForStoreManager(),
            // home:SplashScreenForFinanceManager(),
            // home:PendingTaskCallTypeDescription(),
            // home:SplashScreenForCustomerApp(),
            // home:SplashScreenForCustomerCareManager(),
            // home:SplashScreenForServiceT/echnician(),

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