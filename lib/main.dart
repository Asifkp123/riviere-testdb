import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/homeScreen/home_screen.dart';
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
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/General Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'Modules/General Manager(Web)/Controllers/generalcontroller.dart';
import 'Modules/General Manager(Web)/Controllers/serviceAgreementControllerGM.dart';
import 'Modules/General Manager(Web)/Views/addRegionScreen/addRegionScreen.dart';
import 'Modules/Sales Executive/controller/salesExecutiveAddEnquiryScreencontroller.dart';
import 'Modules/Sales Executive/inhand_products_for_executive.dart';
import 'Modules/Sales Executive/phoneOrder_Screen.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/SalesManager/controllers/serviceAgrementSEController.dart';
import 'Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'Modules/Salesman/views/customerScreen/views/customerDetailsScreen/phoneOrdersScreen_ForSalesman.dart';
import 'Modules/Salesman/views/customerScreen/views/customerDetailsScreen/salesScreen_ForSalesman.dart';
import 'Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart';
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
      create: (context) => ServiceAgreementSEController(),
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

              home: HomeScreenForAdmin());
              // home: SalesManagerNavBarScreen());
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
      Offset(9, 0),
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
      Offset(0, 10),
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
