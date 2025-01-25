import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/crmController.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryControllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/salesController.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/serviceAgreementControllers.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/Provider/saleReportScreenController_Driver.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/homeScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/serviceAgreementControllerForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/notificationScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/inventoryScreenController.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';

import 'Modules/Branch Manager (web)/Branch Controller/branchControllers.dart';
import 'Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'Modules/Customer App/Customer Controller/CustomerApp Controller.dart';
import 'Modules/Customer App/Customer Controller/subscriberController.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/Home Screen/CouponPage/CouponPageLogInApp.dart';
import 'Modules/Driver/HomeScreen.dart';
import 'Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/General Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'Modules/General Manager(Web)/Controllers/generalcontroller.dart';
import 'Modules/General Manager(Web)/Controllers/serviceAgreementControllerGM.dart';
import 'Modules/Sales Executive/controller/salesExecutiveAddEnquiryScreencontroller.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsBottle.dart';
import 'Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'Modules/Salesman/views/serviceAgreementScreen/views/InvoiceForServiceAgreement.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/Store Operator/Provider/StoreOperator_provider.dart';
import 'Modules/Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'Modules/Store Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';
import 'Modules/store manager (Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'Modules/store manager (Web)/Controllers/store_manager_web_controller.dart';
import 'Providers/MainProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    {
      Firebase.initializeApp(
          options: const FirebaseOptions(
              apiKey: "AIzaSyCCwfmwK2dbwiL7jh9fsMELEUCrd0ZI3HE",
              authDomain: "riviere-a1ff4.firebaseapp.com",
              projectId: "riviere-a1ff4",
              storageBucket: "riviere-a1ff4.firebasestorage.app",
              messagingSenderId: "286707382981",
              appId: "1:286707382981:web:7298337c5f310494ffceac",
              measurementId: "G-1QNGDN12YY"));
    }
  } else {
    Firebase.initializeApp();
  }

  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
      create: (context) => MainProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesExecutiveAddEnquiryScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesmenHomescreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementController(),
    ),
    ChangeNotifierProvider(
      create: (context) => SaleReportScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => PaginationScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => StoreManagerProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => CustomerStatusScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => Customerdetailscreencontroller(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesExecutiveHomeScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesmanController_SalesManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesExecutiveScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => RouteProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceTechProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesManagerHomeScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => DriverProviderForSalesManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => NotificationScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => FinanceManagerController(),
    ),
    ChangeNotifierProvider(
      create: (context) => DashboardScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => CashierControllers(),
    ),
    ChangeNotifierProvider(
      create: (context) => LoginScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => HeadCashierDashboardScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => HeadCashierController(),
    ),
    ChangeNotifierProvider(
      create: (context) => StoreManagerWebController(),
    ),
    ChangeNotifierProvider(
      create: (context) => DashboardScreenControllerForStoreManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => InventoryScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => AdminController(),
    ),
    ChangeNotifierProvider(
      create: (context) => DashboardScreenControllerForAdmin(),
    ),
    ChangeNotifierProvider(
      create: (context) => AdminWebController(),
    ),
    ChangeNotifierProvider(
      create: (context) => AdminControllerTwo(),
    ),
    ChangeNotifierProvider(
      create: (context) => HomeScreenController(),
    ),
    ChangeNotifierProvider(
      create: (context) => BranchController(),
    ),
    ChangeNotifierProvider(
      create: (context) => InventoryControllers(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementController(),
    ),
    ChangeNotifierProvider(
      create: (context) => DashboardScreenControllerForBM(),
    ),
    ChangeNotifierProvider(
      create: (context) => SideBarController(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesController(),
    ),
    ChangeNotifierProvider(
      create: (context) => CRMController(),
    ),
    ChangeNotifierProvider(
      create: (context) => CustomerController(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceArgmntController(),
    ),
    ChangeNotifierProvider(
      create: (context) => SubscriberController(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceArgmntController(),
    ),
    ChangeNotifierProvider(
      create: (context) => GeneralController(),
    ),
    ChangeNotifierProvider(
      create: (context) => DashboardScreenControllerForGM(),
    ),
    ChangeNotifierProvider(
      create: (context) => LogInController(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesControllerGM(),
    ),
    ChangeNotifierProvider(
      create: (context) => SideBarControllerForGM(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementControllerGM(),
    ),
    ChangeNotifierProvider(
      create: (context) => Createphoneorderscreencontroller(),
    ),
    ChangeNotifierProvider(
      create: (context) => DriverProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SaleReportScreenController_Driver(),
    ),
    ChangeNotifierProvider(
      create: (context) => StoreOperator_provider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementControllerForSE(),
    ),
  ], child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(460, 1022),
        minTextAdapt: true,
        enableScaleWH: () => false,
        ensureScreenSize: false,
        splitScreenMode: false,
        enableScaleText: () => false,
        // Use builder only if you need to use library outside ScreenUtilInit context
        builder: (_, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(1.0)),
                child: child!,
              );
            },
            // title: 'Flutter Demo',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),

            // home: BottomNavigationBarForSubscriberCustomer(),
            home: SalesManagerNavBarScreen(),
          );
        });
  }
}

class ResponsiveScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Get screen size and device pixel ratio
    final size = MediaQuery.of(context).size;
    final scale = MediaQuery.of(context).devicePixelRatio;

    // Calculate the adjusted size based on the zoom level
    final width = size.width * (scale * .1);
    final height = size.height * (scale * .1);

    return Scaffold(
      appBar: AppBar(
        title: Text('Responsive Example'),
      ),
      body: Center(
        child: Container(
          width: width, // Adjust width based on the screen zoom
          height: height, // Adjust height based on the screen zoom
          color: Colors.blue,
          child: Center(
            child: Text(
              'Screen size: ${size.width} x ${size.height}\n'
              'Adjusted size: $width x $height\n'
              'Scale: $scale',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
