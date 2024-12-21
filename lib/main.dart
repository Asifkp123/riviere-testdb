import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/homeScreenForHeadCashier.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/homeScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/notificationScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/customerStatusScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';


import 'Modules/Cashier(Web)/Controllers/casher_controller.dart';
import 'Modules/Cashier(Web)/Views/coupon_details_for_cashier.dart';
import 'Modules/Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/sales_by_cash_for_HC.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/sales_by_cash_for_all.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/total_recieved_amount_all.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/total_recieved_amount_screen.dart';
import 'Modules/Finance Manager(Web)/views/head_cashiers/total_sales_amount_for_head_cashiers.dart';
import 'Modules/Finance Manager(Web)/Controllers/loginScreenController.dart';
import 'Modules/SalesManager/controllers/Route_Controllers.dart';
import 'Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'Modules/Service Technician/controllers/serviceTech_Provider.dart';
import 'Modules/store manager (Web)/views/Inventory Report/inventory_report_for_smweb.dart';
import 'Modules/store manager (Web)/views/current_status_storemanager.dart';
import 'Modules/store manager (Web)/views/edit_moq_storeweb.dart';
import 'Modules/store manager (Web)/views/minimun_order_storeweb.dart';
import 'Modules/store manager (Web)/views/route_bottle_storeweb.dart';
import 'Modules/store manager (Web)/views/route_storeweb.dart';
import 'Modules/store manager (Web)/Controllers/store_manager_web_controller.dart';
import 'Modules/store manager (Web)/views/Inventory Transfer/inventory_transfer_home_for_smweb.dart';
import 'Providers/MainProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb)
    await {
      Firebase.initializeApp(
          options: FirebaseOptions(
              apiKey: "AIzaSyCCwfmwK2dbwiL7jh9fsMELEUCrd0ZI3HE",
              authDomain: "riviere-a1ff4.firebaseapp.com",
              projectId: "riviere-a1ff4",
              storageBucket: "riviere-a1ff4.firebasestorage.app",
              messagingSenderId: "286707382981",
              appId: "1:286707382981:web:7298337c5f310494ffceac",
              measurementId: "G-1QNGDN12YY"))
    };
  else {
    Firebase.initializeApp();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => MainProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => Salesmanhomescreencontroller(),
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
        ), ChangeNotifierProvider(
          create: (context) => HeadCashierController(),
        ),
        ChangeNotifierProvider(
          create: (context) => StoreManagerWebController(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        // home:  BottomNavigation(),
        // home: NavBarScreen(),
        home:   RouteBottleStoreweb(),
        // home: NavBarScreen(),
        // home:  BottomNavigation(),
        // home: BottomNavigation(),
        // home: ServiceTechnicianHomeScreen(),
        // home: SplashScreen(),
        // home: BuildingSettings(),
      ),
    );
  }
}

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final loginProvider = Provider.of<LoginScreenController>(context);

    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Image.asset(
              'assets/rivier_new.png',
              scale: 1.2,
            ),
            Container(
              padding: EdgeInsets.all(50),
              margin: EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Welcome !",
                    style: TextStyle(
                      fontSize: 41,
                      fontWeight: FontWeight.w200,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "Log in with your mobile number and OTP",
                    style: TextStyle(
                        fontSize: 11, fontWeight: wt400, color: Colors.black),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: 350,
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Mobile Number",
                            style:
                                TextStyle(fontSize: 14, color: Colors.black54),
                          ),
                        ),
                        SizedBox(height: 10),
                        TextField(
                          maxLength: 10,
                          keyboardType: TextInputType.phone,
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Color(0xFFF0F2F5),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 15),
                            hintText: "+971-xxxxxxxx",
                            hintStyle: TextStyle(color: Colors.black45),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onChanged: (value) =>
                              loginProvider.updateMobileNumber(value),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "OTP",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Validity ${loginProvider.formattedTime} seconds",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      6,
                      (index) => Container(
                        margin: EdgeInsets.symmetric(horizontal: 5),
                        height: 50,
                        width: 50,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                          decoration: InputDecoration(
                            counterText: "",
                            contentPadding: EdgeInsets.zero,
                            filled: true,
                            fillColor: Color(0xFFF0F2F5),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onChanged: (value) {
                            if (value.length == 1 && index < 5) {
                              FocusScope.of(context).nextFocus();
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () => loginProvider.resetTimer(),
                    child: Text(
                      "Resend OTP",
                      style: TextStyle(
                        color: blue8ED0,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: 350,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        print("Mobile Number: ${loginProvider.mobileNumber}");
                        print("Logging in...");
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF2C4BA6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "Log In",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
