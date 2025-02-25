import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/authProvider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/databaseFuctionsController.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
import 'package:riviere/Modules/Admin(web)/views/LoginScreen/loginScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/addCustomerScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/homeScreen/home_screen.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/authProviderForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/crmProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/inventoryProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/salesProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/serviceAgreementProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/LoginScreen/loginScreenForBM.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/authProviderForCashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/LoginScreen/loginScreenForCashier.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/authProviderForCustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/LoginScreen/loginScreenForCustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/authProviderForCashier.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/LoginScreen/loginScreenForCustomerCareManager.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/Provider/authProviderForDriver.dart';
import 'package:riviere/Modules/Driver/Provider/saleReportScreenController_Driver.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/authProviderForFM.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/loginScreen/loginScreenForFM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/authProviderForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/LoginScreen/loginScreenForGM.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/authProviderForHC.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/LoginScreen/loginScreenForHC.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/authProviderForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/serviceAgreementControllerForSE.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/authProviderForSalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/notificationScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/Salesman/controllers/authProviderForSalesMan.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Salesman/views/splashScreen/splashScreenForDriver.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/authProviderForServiceTechnician.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/authProviderForStoreOperator.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/authProviderForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/inventoryScreenController.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/LoginScreen/loginScreenForStoreManager.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';

import 'Modules/Admin(web)/views/offersScreen/offerDetails.dart';
import 'Modules/Branch Manager (web)/Branch Controller/branchProvider.dart';
import 'Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'Modules/Customer App/Customer Controller/CustomerApp Controller.dart';
import 'Modules/Customer App/Customer Controller/subscriberController.dart';
import 'Modules/Customer App/views/GuestCustomer/Views/BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';
import 'Modules/Customer App/views/LoginCustomer/Views/BottomNavigationBar For LogIn Customer/BottomNavigationBarForLoginCustomer.dart';
import 'Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'Modules/Customer Care (Web)/views/ExistingCustomer_Details.dart';
import 'Modules/Customer Care (Web)/views/HomeScreen_CustomerCare.dart';
import 'Modules/Customer Care (Web)/views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import 'Modules/Customer Care Manager(web)/views/homePage.dart/home_page.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/General Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'Modules/General Manager(Web)/Controllers/generalcontroller.dart';
import 'Modules/General Manager(Web)/Controllers/serviceAgreementControllerGM.dart';
import 'Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import 'Modules/Sales Executive/splashScreenForSE.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/SalesManagerReportController.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'Modules/SalesManager/controllers/serviceAgrementSEController.dart';
import 'Modules/SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import 'Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/Store Operator/Provider/StoreOperator_provider.dart';
import 'Modules/store manager (Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'Modules/store manager (Web)/Controllers/store_manager_web_controller.dart';
import 'Providers/MainProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    {
      await Firebase.initializeApp(
          options: const FirebaseOptions(
              apiKey: "AIzaSyBF5Lbjln0YHVhgVFjJXWx-JmyuWMGjoo0",
              authDomain: "riviere-a1ff4.firebaseapp.com",
              projectId: "riviere-a1ff4",
              storageBucket: "riviere-a1ff4.firebasestorage.app",
              messagingSenderId: "286707382981",
              appId: "1:286707382981:web:7298337c5f310494ffceac",
              measurementId: "G-1QNGDN12YY"));
    }
  } else {
    await Firebase.initializeApp();
  }

  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
      create: (context) => PaginationProvider(),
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
      create: (context) => ServiceAgreementProvider(),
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
      create: (context) => CustomerdetailscreenProvider(),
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
      create: (context) => LoginScreenProvider(),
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
      create: (context) => DashboardScreenProviderForAdmin(),
    ),
    ChangeNotifierProvider(
      create: (context) => AdminWebProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AdminProviderTwo(),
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
      create: (context) => ServiceAgreementProvider(),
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
      create: (context) => SaleReportScreenProvider_Driver(),
    ),
    ChangeNotifierProvider(
      create: (context) => StoreOperator_provider(),
    ),
    ChangeNotifierProvider(
      create: (context) => ServiceAgreementProviderForSE(),
    ),
    ChangeNotifierProvider(
      create: (context) => DatabaseFunctionProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesManagerReportProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForAdmin(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForSE(),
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
      create: (context) => AuthProviderForGM(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForHC(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForStoreManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForCashier(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForCustomerCare(),
    ),
    ChangeNotifierProvider(
      create: (context) => AuthProviderForCustomerCareManager(),
    ),
    ChangeNotifierProvider(
      create: (context) => CustomerCareWebMainProvider(),
    ),
    ChangeNotifierProvider(
      create: (context) => SalesManagerMainProvider(),
    ),
  ], child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        // Use builder only if you need to use library outside ScreenUtilInit context
        builder: (context, child) {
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
              // home: SplashScreenForDriver()
              // home: SalesManagerNavBarScreen()
              // home: SalesManagerNavBarScreen()
              // home: HomeScreenForAdmin()
              // home: SplashScreenForSE()
              home: NavBarScreen(userId: '', userName: '', userPhone: '', region: '', regionId: '',)
            // home: OfferDetails(),
              );
        });
  }
}

class ResponsiveScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenUtil = ScreenUtil(context);

    return Scaffold(
      body: Center(
        child: Container(
          width: screenUtil.dynamicWidth(1.0), // 50% of screen width
          height: screenUtil.dynamicHeight(0.2), // 20% of screen height
          color: Colors.blue,
          child: Center(
            child: Text(
              'Screen Width: ${screenUtil.width}\nScreen Height: ${screenUtil.height}',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: screenUtil.dynamicWidth(0.04)),
            ),
          ),
        ),
      ),
    );
  }
}

class FolderCard extends StatelessWidget {
  final String title;
  final String date;
  final double progress;

  const FolderCard({
    Key? key,
    required this.title,
    required this.date,
    required this.progress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomPaint(
        painter: FolderShapePainter(),
        child: Container(
          width: 250,
          padding:
              const EdgeInsets.only(top: 20, left: 16, right: 16, bottom: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Colors.pink,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Icon(
                      Icons.stop,
                      color: Colors.white,
                      size: 12,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Progress",
                    style: TextStyle(fontSize: 14),
                  ),
                  Text(
                    "${(progress * 100).toInt()}%",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey[300],
                color: Colors.blue,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    date,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Icon(
                    Icons.edit,
                    size: 18,
                    color: Colors.blue[400],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FolderShapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final path = Path();
    const borderRadius = 8.0;
    path.moveTo(0, 10);
    path.arcToPoint(
      const Offset(9, 0),
      radius: const Radius.circular(9),
      clockwise: true,
    );
    //path.lineTo(0, 0); // Tab top-left corner
    path.lineTo(80, 0); // Tab width
    path.lineTo(96, 20); // Tab bottom-right corner
    path.lineTo(size.width - borderRadius, 20);
    path.arcToPoint(
      Offset(size.width, 20 + borderRadius),
      radius: const Radius.circular(borderRadius),
      clockwise: true,
    );
    path.lineTo(size.width, size.height - borderRadius);
    path.arcToPoint(
      Offset(size.width - borderRadius, size.height),
      radius: const Radius.circular(borderRadius),
      clockwise: true,
    );
    path.lineTo(borderRadius, size.height);
    path.arcToPoint(
      Offset(0, size.height - borderRadius),
      radius: const Radius.circular(borderRadius),
      clockwise: true,
    );
    path.lineTo(0, 20 + borderRadius);
    path.arcToPoint(
      const Offset(0, 10),
      radius: const Radius.circular(0),
      clockwise: true,
    );

    canvas.drawPath(path, paint);

    // Add a border
    final borderPaint = Paint()
      ..color = Colors.grey[300]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class ScreenUtil {
  final BuildContext context;

  ScreenUtil(this.context);

  Size get size => MediaQuery.of(context).size;

  double get width => size.width;

  double get height => size.height;

  double get scale => MediaQuery.of(context).devicePixelRatio;

  double dynamicWidth(double value) => size.width * value;

  double dynamicHeight(double value) => size.height * value;
}
